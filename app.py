#!/usr/bin/env python3
"""
TOC Interview Agent — Web backend
Uses Anthropic SDK directly; no hermes/whisper-server dependency.
STT is handled client-side via the browser Web Speech API.
"""

import os
import uuid
import json
from pathlib import Path
from flask import Flask, request, jsonify, send_from_directory
import anthropic

app = Flask(__name__, template_folder="templates")

# ── Load knowledge base at startup ───────────────────────────────────────────

BASE = Path(__file__).parent

def _load_wiki() -> str:
    wiki_dir = BASE / "wiki" / "pages"
    parts = []
    # Load the 16 numbered files; skip the large overview and index
    for i in range(1, 17):
        prefix = f"{i:02d}-"
        matches = sorted(wiki_dir.glob(f"{prefix}*.md"))
        for f in matches:
            parts.append(f"### [{f.name}]\n{f.read_text()}")
    return "\n\n".join(parts)

def _load_graph() -> str:
    graph_file = BASE / "wiki" / "graph" / "knowledge-graph.json"
    if graph_file.exists():
        data = json.loads(graph_file.read_text())
        # Trim to reduce token count — keep nodes and edges, drop knowledgeMeta content
        for node in data.get("nodes", []):
            node.pop("knowledgeMeta", None)
        return json.dumps(data, separators=(",", ":"))
    return "{}"

def _load_skill_instructions() -> str:
    skill_file = Path.home() / ".hermes" / "skills" / "education" / "toc-interview-agent" / "SKILL.md"
    if skill_file.exists():
        text = skill_file.read_text()
        # Strip YAML frontmatter
        if text.startswith("---"):
            end = text.find("\n---", 3)
            if end != -1:
                text = text[end + 4:]
        return text
    return ""

print("Loading knowledge base…", flush=True)
_WIKI_CONTENT = _load_wiki()
_GRAPH = _load_graph()
_SKILL = _load_skill_instructions()

SYSTEM_PROMPT = f"""{_SKILL}

---

## EMBEDDED KNOWLEDGE BASE

The following are the full contents of the 16 wiki files you must use for
question generation and answer evaluation. Always cite the exact filename
in your `📖 Source:` line.

{_WIKI_CONTENT}

---

## EMBEDDED KNOWLEDGE GRAPH (trimmed — no content fields)

{_GRAPH}
"""

print(f"System prompt: {len(SYSTEM_PROMPT):,} chars", flush=True)

# ── Session store ─────────────────────────────────────────────────────────────
# { session_id: [{"role": "user"|"assistant", "content": "..."}] }
_sessions: dict[str, list] = {}

_client = anthropic.Anthropic(api_key=os.environ.get("ANTHROPIC_API_KEY"))

MODEL = "claude-sonnet-4-6"
MAX_TOKENS = 2048

# ── Routes ────────────────────────────────────────────────────────────────────

@app.route("/")
def index():
    return send_from_directory("templates", "index.html")


@app.route("/chat", methods=["POST"])
def chat():
    data = request.get_json(force=True)
    message = (data.get("message") or "").strip()
    session_id = data.get("session_id") or str(uuid.uuid4())

    if not message:
        return jsonify({"error": "empty message"}), 400

    history = _sessions.setdefault(session_id, [])
    history.append({"role": "user", "content": message})

    try:
        resp = _client.messages.create(
            model=MODEL,
            max_tokens=MAX_TOKENS,
            system=SYSTEM_PROMPT,
            messages=history,
        )
        reply = resp.content[0].text
        history.append({"role": "assistant", "content": reply})
        return jsonify({"response": reply, "session_id": session_id})
    except Exception as e:
        history.pop()   # roll back the user message on error
        return jsonify({"error": str(e)}), 500


@app.route("/reset", methods=["POST"])
def reset():
    data = request.get_json(force=True) or {}
    sid = data.get("session_id")
    if sid and sid in _sessions:
        del _sessions[sid]
    return jsonify({"ok": True})


# ── Entry point ───────────────────────────────────────────────────────────────

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 8080))
    print(f"TOC Interview Agent → http://localhost:{port}", flush=True)
    app.run(host="0.0.0.0", port=port, debug=False)
