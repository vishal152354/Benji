#!/usr/bin/env bash
# setup.sh — checks all dependencies for the TOC Interview Agent

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

ok()   { echo -e "${GREEN}  ✓ $1${NC}"; }
warn() { echo -e "${RED}  ✗ $1${NC}"; ERRORS=$((ERRORS+1)); }
info() { echo -e "${YELLOW}  → $1${NC}"; }

ERRORS=0
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo ""
echo "========================================"
echo "  TOC Interview Agent — Setup Check"
echo "========================================"
echo ""

# 1. Check Hermes
if command -v hermes &>/dev/null; then
    HERMES_VER=$(hermes --version 2>/dev/null | grep -o 'v[0-9.]*' | head -1)
    ok "Hermes is installed ($HERMES_VER)"
else
    warn "Hermes is not installed — install via: curl -fsSL https://hermes.sh | bash"
fi

# 2. Check toc-interview-agent skill
if hermes skills list 2>/dev/null | grep -q "toc-interview-agent"; then
    ok "toc-interview-agent skill is installed"
else
    warn "toc-interview-agent skill not found — installing now..."
    SKILL_SRC="$HOME/toc-project/skill/SKILL.md"
    if [ -f "$SKILL_SRC" ]; then
        hermes skills install "file://$SKILL_SRC" --category education --name toc-interview-agent --yes 2>/dev/null \
            && ok "toc-interview-agent skill installed" \
            || warn "Skill install failed — check ~/.hermes/skills/education/toc-interview/SKILL.md"
    else
        # Fallback: check if it's already in hermes skills dir
        if [ -f "$HOME/.hermes/skills/education/toc-interview-agent/SKILL.md" ]; then
            ok "toc-interview-agent SKILL.md found in hermes dir (will be picked up on next hermes restart)"
        else
            warn "Skill SKILL.md not found. Run: cp skill/SKILL.md ~/.hermes/skills/education/toc-interview-agent/SKILL.md"
        fi
    fi
fi

# 3. Check wiki pages
WIKI_DIR="$SCRIPT_DIR/wiki/pages"
if [ -d "$WIKI_DIR" ]; then
    COUNT=$(ls "$WIKI_DIR"/*.md 2>/dev/null | wc -l | tr -d ' ')
    if [ "$COUNT" -gt 0 ]; then
        ok "Wiki pages found: $COUNT .md files in wiki/pages/"
    else
        warn "Wiki pages directory exists but is empty: $WIKI_DIR"
    fi
else
    warn "Wiki pages directory missing: $WIKI_DIR"
    info "Run: mkdir -p wiki/pages && cp ~/Documents/Interview\\ agent\\ TOC\\ handbook/karpathi\\ wiki/*.md wiki/pages/"
fi

# 4. Check knowledge graph
GRAPH_DIR="$SCRIPT_DIR/wiki/graph"
GRAPH_FILE="$GRAPH_DIR/knowledge-graph.json"
if [ -f "$GRAPH_FILE" ]; then
    SIZE=$(wc -c < "$GRAPH_FILE" | tr -d ' ')
    ok "Knowledge graph found: knowledge-graph.json ($SIZE bytes)"
else
    warn "Knowledge graph missing: $GRAPH_FILE"
    info "Run: mkdir -p wiki/graph && cp ~/Documents/Interview\\ agent\\ TOC\\ handbook/knowledge\\ graph/knowledge-graph.json wiki/graph/"
fi

# 5. Check Ollama model (optional — warns but doesn't block)
if command -v ollama &>/dev/null; then
    if ollama list 2>/dev/null | grep -q "gemma4"; then
        ok "Ollama model gemma4 is available locally"
    else
        info "Ollama installed but gemma4 model not found locally (using Ollama Cloud — that's fine)"
    fi
else
    info "Ollama CLI not found locally — using Ollama Cloud API via Hermes config"
fi

echo ""
echo "========================================"
if [ "$ERRORS" -eq 0 ]; then
    echo -e "${GREEN}  All checks passed! Ready to launch.${NC}"
    echo -e "${GREEN}  Run: bash start-interview.sh${NC}"
else
    echo -e "${RED}  $ERRORS check(s) failed — see warnings above.${NC}"
fi
echo "========================================"
echo ""

exit $ERRORS
