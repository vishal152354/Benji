#!/usr/bin/env python3
"""
Push-to-talk recorder for TOC Interview Agent.
Hold SPACE → records mic via ffmpeg (SIGINT for clean WAV flush on release).
Writes a sentinel file when recording actually starts so the shell can
show a "Recording..." indicator without polling.

Usage: python3 ptt_recorder.py <wav_output_path> <sentinel_path>
Exits 0 on success, 1 on timeout or error.
"""
import sys
import os
import subprocess
import signal
import threading
from pynput import keyboard

if len(sys.argv) < 3:
    print("Usage: ptt_recorder.py <wav_path> <sentinel_path>", file=sys.stderr)
    sys.exit(1)

WAV_PATH      = sys.argv[1]
SENTINEL_PATH = sys.argv[2]   # created when recording starts
MIC_DEVICE    = ":0"
TIMEOUT_SECS  = 60

_lock      = threading.Lock()
_recording = False
_ffmpeg    = None
_done      = threading.Event()


def _start():
    global _recording, _ffmpeg
    _ffmpeg = subprocess.Popen(
        [
            "ffmpeg", "-y",
            "-f", "avfoundation",
            "-i", MIC_DEVICE,
            "-ar", "16000",
            "-ac", "1",
            WAV_PATH,
        ],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    _recording = True
    # Write sentinel so the shell knows recording has begun
    try:
        open(SENTINEL_PATH, "w").close()
    except OSError:
        pass


def _stop():
    global _recording
    with _lock:
        if not _recording:
            return
        _recording = False
    if _ffmpeg and _ffmpeg.poll() is None:
        # SIGINT → ffmpeg writes a valid RIFF/WAV header and flushes cleanly
        _ffmpeg.send_signal(signal.SIGINT)
        _ffmpeg.wait()
    _done.set()


def on_press(key):
    if key == keyboard.Key.space:
        with _lock:
            already = _recording
        if not already:
            _start()


def on_release(key):
    if key == keyboard.Key.space:
        _stop()
        return False   # stops the listener


with keyboard.Listener(on_press=on_press, on_release=on_release) as listener:
    timed_out = not _done.wait(timeout=TIMEOUT_SECS)
    listener.stop()

if timed_out:
    _stop()
    sys.exit(1)

sys.exit(0)
