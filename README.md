# TOC Interview Agent

An AI-powered academic interview agent for students studying the **Theory of Constraints (TOC)**. Runs 10-question adaptive quiz sessions via the Hermes Agent framework, drawing from a structured wiki and knowledge graph.

---

## What This Does

- Greets the student and asks them to pick a difficulty: **Beginner / Intermediate / Advanced**
- Asks 10 questions, one at a time, selected from 16 TOC topic areas via a knowledge graph
- Evaluates answers and awards **10 / 5 / 0 points** (correct / partial / incorrect)
- Gives sourced feedback citing the exact wiki file after every answer
- Adapts difficulty automatically (3 consecutive correct = level up; 3 incorrect = level down)
- Supports student commands: `hint`, `skip` (max 3), `quit`, `repeat`
- Ends with a full performance summary: score out of 100, grade (A+ → F), topics covered, areas to review

---

## How to Run

```bash
bash ~/toc-project/start-interview.sh
```

That's it. The script runs setup checks, then launches Hermes with the TOC Interview Agent skill active.

---

## How to Update the Skill

1. Edit the skill definition:
   ```bash
   nano ~/.hermes/skills/education/toc-interview/SKILL.md
   ```
2. Also keep the local copy in sync:
   ```bash
   cp ~/.hermes/skills/education/toc-interview/SKILL.md \
      ~/Documents/Interview\ agent\ TOC\ handbook/skill/SKILL.md
   ```
3. Hermes picks up the change automatically on next launch (no reinstall needed for local skills).

---

## How to Rebuild the Wiki and Knowledge Graph

### Update Wiki Pages
If you edit or add `.md` files in the source folder:
```bash
cp ~/Documents/Interview\ agent\ TOC\ handbook/karpathi\ wiki/*.md \
   ~/toc-project/wiki/pages/
```

### Update Knowledge Graph
If you regenerate `knowledge-graph.json`:
```bash
cp ~/Documents/Interview\ agent\ TOC\ handbook/knowledge\ graph/knowledge-graph.json \
   ~/toc-project/wiki/graph/
```

---

## Project Folder Structure

```
~/toc-project/
├── README.md                  ← this file
├── setup.sh                   ← pre-flight checks (Hermes, skill, wiki, graph)
├── start-interview.sh         ← one-command launcher
│
├── wiki/
│   ├── pages/                 ← 16 Karpathy wiki .md files (topic knowledge)
│   │   ├── 01-the-core-idea.md
│   │   ├── 02-the-five-focusing-steps.md
│   │   ├── 03-throughput-accounting.md
│   │   ├── 04-critical-chain-project-management.md
│   │   ├── 05-drum-buffer-rope-manufacturing.md
│   │   ├── 06-distribution-and-supply-chain.md
│   │   ├── 07-performance-measures.md
│   │   ├── 08-thinking-processes.md
│   │   ├── 09-continuous-improvement.md
│   │   ├── 10-strategy-marketing-sales.md
│   │   ├── 11-toc-in-services.md
│   │   ├── 12-toc-in-complex-environments.md
│   │   ├── 13-implementation-change-management.md
│   │   ├── 14-glossary.md
│   │   ├── 15-common-mistakes-gotchas.md
│   │   └── 16-goldratt-reading-roadmap.md
│   │
│   └── graph/                 ← knowledge graph for topic navigation
│       ├── knowledge-graph.json
│       └── meta.json
│
└── raw/                       ← mirror of wiki pages (for deep-dive reference)
    └── (same .md files as wiki/pages/)

~/.hermes/skills/education/toc-interview/
└── SKILL.md                   ← installed Hermes skill definition
```

---

## Mac Source Folder

Original project files live at:

```
~/Documents/Interview agent TOC handbook/
├── TOC handbook.pdf           ← original handbook (reference)
├── karpathi wiki/             ← wiki .md files (source for wiki/pages/)
├── knowledge graph/           ← knowledge-graph.json (source for wiki/graph/)
└── skill/SKILL.md             ← original skill definition
```

---

## Scoring Quick Reference

| Verdict   | Points | Condition                                      |
|-----------|--------|------------------------------------------------|
| ✅ Correct | +10    | Answer covers all key concepts accurately      |
| ⚠️ Partial | +5     | Mostly right, missing one element or minor error |
| ❌ Incorrect | +0   | Wrong, blank, off-topic, or contradicts source |

| Score  | Grade | Message                          |
|--------|-------|----------------------------------|
| 90–100 | A+    | Outstanding command of TOC       |
| 80–89  | A     | Excellent understanding          |
| 70–79  | B     | Good understanding, minor gaps   |
| 60–69  | C     | Passing — review weak areas      |
| 50–59  | D     | Below passing — significant gaps |
| 0–49   | F     | Needs full review                |

---

## Requirements

- macOS (Intel or Apple Silicon)
- [Hermes Agent](https://hermes.sh) v0.14+
- Ollama Cloud configured in `~/.hermes/config.yaml` with model `gemma4:31b`
