#!/usr/bin/env bash
# audio-interview.sh — TOC Interview Agent with push-to-talk voice I/O
# Hold SPACE to speak, release SPACE to send.
# STT: whisper-server (model loaded once, hot for the whole session)
# TTS: macOS say

# ── Config ────────────────────────────────────────────────────────────────────
WHISPER_MODEL="$HOME/.whisper/models/ggml-base.en.bin"
WHISPER_PORT=18765
VOICE="Samantha"          # change with: say -v ? to list voices
SKILL="toc-interview-agent"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PTT_SCRIPT="$SCRIPT_DIR/ptt_recorder.py"

TMP_DIR=$(mktemp -d /tmp/toc-audio-XXXX)
SESSION_FILE="$TMP_DIR/session_id"
WSRV_PID_FILE="$TMP_DIR/whisper_server.pid"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
DIM='\033[2m'
NC='\033[0m'

# ── Cleanup ───────────────────────────────────────────────────────────────────
cleanup() {
    # Stop whisper-server
    if [ -f "$WSRV_PID_FILE" ]; then
        kill "$(cat "$WSRV_PID_FILE")" 2>/dev/null || true
    fi
    rm -rf "$TMP_DIR"
    echo -e "\n${GREEN}Session ended.${NC}"
}
trap cleanup EXIT
trap 'cleanup; exit 130' INT TERM

# ── TTS ───────────────────────────────────────────────────────────────────────
speak() {
    # Strip markdown/emoji then pass to say.
    # Uses printf | python3 -c so stdin is the pipe, not the script.
    local text="$1"
    local clean
    clean=$(printf '%s' "$text" | python3 -c "
import sys, re
t = sys.stdin.read()
t = t.replace('✅', '').replace('⚠️', '').replace('❌', '')
t = t.replace('💡', '').replace('📖', '')
t = t.replace('📈', 'Great progress!').replace('📉', 'Let us consolidate.')
t = t.replace('━', '').replace('─', '')
t = re.sub(r'_\(Commands:[^)_]*\)_', 'Hold space to answer. Say hint, skip, quit, or repeat.', t)
t = re.sub(r'\*\*|__', '', t)
t = re.sub(r'(?<!\w)[*_](?!\w)', '', t)
t = t.replace('\`', '')
t = re.sub(r'^#+\s*', '', t, flags=re.MULTILINE)
t = re.sub(r'\n{3,}', '\n\n', t)
print(t.strip())
")
    [ -n "$clean" ] && say -v "$VOICE" "$clean"
}

# ── Whisper server ────────────────────────────────────────────────────────────
start_whisper_server() {
    echo -e "${DIM}  Loading speech model (first time only)...${NC}" >&2
    whisper-server \
        -m "$WHISPER_MODEL" \
        --port "$WHISPER_PORT" \
        -nt -l en \
        --threads 4 \
        2>/dev/null &
    echo $! > "$WSRV_PID_FILE"

    # Wait until server is ready (up to 30s)
    local attempts=0
    while ! curl -sf "http://localhost:$WHISPER_PORT/" >/dev/null 2>&1; do
        sleep 0.5
        attempts=$((attempts + 1))
        if [ "$attempts" -ge 60 ]; then
            echo "ERROR: whisper-server failed to start" >&2
            exit 1
        fi
    done
    echo -e "${GREEN}  Speech model ready.${NC}" >&2
}

transcribe_wav() {
    local wavfile="$1"
    curl -sf "http://localhost:$WHISPER_PORT/inference" \
        -F "file=@${wavfile}" \
        -F "response_format=text" \
        2>/dev/null | tr -d '\n' | sed 's/^[[:space:]]*//'
}

# ── Push-to-talk ──────────────────────────────────────────────────────────────
listen_ptt() {
    local wavfile="$TMP_DIR/input_$(date +%s).wav"
    local sentinel="$TMP_DIR/recording_active"
    rm -f "$sentinel"

    # Show prompt on stderr so it prints to terminal but is NOT captured by $()
    echo -e "\n${BOLD}${YELLOW}  ▸ Hold [SPACE] to speak, release to send${NC}" >&2

    # Launch ptt_recorder in background, watch for sentinel, then wait
    python3 "$PTT_SCRIPT" "$wavfile" "$sentinel" &
    local ptt_pid=$!

    # Poll for sentinel to show "Recording..." indicator
    local waited=0
    while kill -0 "$ptt_pid" 2>/dev/null && [ ! -f "$sentinel" ]; do
        sleep 0.05
        waited=$((waited + 1))
        [ "$waited" -gt 100 ] && break   # 5s safety cap before recording starts
    done

    if [ -f "$sentinel" ]; then
        echo -e "${RED}  🔴 Recording...${NC}" >&2
    fi

    wait "$ptt_pid"
    local rc=$?

    if [ "$rc" -ne 0 ] || [ ! -f "$wavfile" ]; then
        echo "" >&2
        return 1
    fi

    # Require at least 8KB (roughly 0.25s of 16kHz mono audio + WAV header)
    local size
    size=$(wc -c < "$wavfile" 2>/dev/null || echo 0)
    if [ "$size" -lt 8192 ]; then
        rm -f "$wavfile"
        echo "" >&2
        return 1
    fi

    echo -e "${DIM}  Transcribing...${NC}" >&2

    local text
    text=$(transcribe_wav "$wavfile")
    rm -f "$wavfile"

    # Only echo the transcription to stdout — caller captures this
    echo "$text"
}

# ── Hermes (session-aware) ────────────────────────────────────────────────────
send_to_hermes() {
    local query="$1"
    local sid
    sid=$(cat "$SESSION_FILE" 2>/dev/null || true)

    if [ -z "$sid" ]; then
        # Capture stderr separately to extract session_id without extra CLI call
        hermes chat -s "$SKILL" -q "$query" -Q --max-turns 1 \
            2>"$TMP_DIR/hermes_err" \
            > "$TMP_DIR/response"
        sid=$(grep "^session_id:" "$TMP_DIR/hermes_err" | awk '{print $2}')
        echo "$sid" > "$SESSION_FILE"
    else
        hermes chat -s "$SKILL" --resume "$sid" -q "$query" -Q --max-turns 1 \
            2>/dev/null \
            > "$TMP_DIR/response"
    fi

    cat "$TMP_DIR/response"
}

# ── Pre-flight ────────────────────────────────────────────────────────────────
preflight() {
    local ok=true

    command -v whisper-server &>/dev/null \
        || { echo "ERROR: whisper-server not found — run: brew install whisper-cpp"; ok=false; }
    [ -f "$WHISPER_MODEL" ] \
        || { echo "ERROR: Model missing: $WHISPER_MODEL"; ok=false; }
    command -v ffmpeg &>/dev/null \
        || { echo "ERROR: ffmpeg not found — run: brew install ffmpeg"; ok=false; }
    command -v curl &>/dev/null \
        || { echo "ERROR: curl not found"; ok=false; }
    command -v hermes &>/dev/null \
        || { echo "ERROR: hermes not installed"; ok=false; }
    command -v python3 &>/dev/null \
        || { echo "ERROR: python3 not found"; ok=false; }
    python3 -c "import pynput" 2>/dev/null \
        || { echo "ERROR: pynput missing — run: pip3 install pynput"; ok=false; }
    [ -f "$PTT_SCRIPT" ] \
        || { echo "ERROR: ptt_recorder.py not found at $PTT_SCRIPT"; ok=false; }

    if [ "$ok" = false ]; then
        exit 1
    fi

    # Accessibility check — pynput needs it for global key monitoring
    local acc_msg
    acc_msg=$(python3 -W ignore -c "
from pynput import keyboard
import time, threading
msg = []
def on_press(k): pass
l = keyboard.Listener(on_press=on_press)
l.start()
time.sleep(0.3)
l.stop()
" 2>&1)
    if echo "$acc_msg" | grep -q "not trusted"; then
        echo ""
        echo -e "${YELLOW}⚠️  Accessibility permission required for push-to-talk keyboard detection.${NC}"
        echo ""
        echo "  Open: System Settings → Privacy & Security → Accessibility"
        echo "  Add your terminal app (Terminal or iTerm2), then re-run."
        echo ""
        open 'x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility' 2>/dev/null || true
        exit 1
    fi
}

# ── Main ─────────────────────────────────────────────────────────────────────
preflight

clear
echo -e "${GREEN}╔══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║    TOC Interview Agent — Voice Mode      ║${NC}"
echo -e "${GREEN}╠══════════════════════════════════════════╣${NC}"
echo -e "${GREEN}║  ${BOLD}Hold SPACE${NC}${GREEN} to speak, release to send    ║${NC}"
echo -e "${GREEN}║  Say ${BOLD}\"quit\"${NC}${GREEN} or press ${BOLD}Ctrl+C${NC}${GREEN} to exit      ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════╝${NC}"
echo ""

start_whisper_server

# Start session — trigger greeting from skill
echo -e "${CYAN}⏳ Connecting to agent...${NC}"
RESPONSE=$(send_to_hermes "Hello, start the TOC interview session")

echo ""
echo -e "${CYAN}${BOLD}Agent:${NC}"
echo "$RESPONSE"
echo ""
speak "$RESPONSE"

# ── Conversation loop ─────────────────────────────────────────────────────────
while true; do
    USER_INPUT=$(listen_ptt)
    EXIT_CODE=$?

    if [ "$EXIT_CODE" -ne 0 ] || [ -z "$(echo "$USER_INPUT" | tr -d '[:space:]')" ]; then
        MSG="I didn't catch that — hold SPACE and speak clearly."
        echo -e "\n${CYAN}${BOLD}Agent:${NC} $MSG" >&2
        speak "$MSG"
        continue
    fi

    echo -e "\n${GREEN}${BOLD}You:${NC} $USER_INPUT"
    echo ""

    # Quit command
    if echo "$USER_INPUT" | grep -qiE '\b(quit|exit|stop|goodbye|bye)\b'; then
        RESPONSE=$(send_to_hermes "quit")
        echo -e "${CYAN}${BOLD}Agent:${NC}"
        echo "$RESPONSE"
        speak "$RESPONSE"
        break
    fi

    RESPONSE=$(send_to_hermes "$USER_INPUT")
    echo -e "${CYAN}${BOLD}Agent:${NC}"
    echo "$RESPONSE"
    echo ""
    speak "$RESPONSE"

    # Detect session complete
    if echo "$RESPONSE" | grep -q "TOC INTERVIEW SESSION COMPLETE"; then
        echo -e "${GREEN}Session complete!${NC}"
        break
    fi
done
