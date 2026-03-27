# status-memory

Keeps a compact, agent-readable `PROJECT_MEMORY.md` inside your project so Claude remembers where you left off across sessions. Invoke it manually at the end of a session or after a big change — it writes a snapshot of your stack, completed work, pending tasks, key decisions, and open questions, all under 120 lines.

On the first run it also patches your project's `CLAUDE.md` so that future sessions load the memory file automatically and silently.

---

## Install

Copy this folder into your project's `.claude/skills/` directory:

```bash
cp -r path/to/Agent-Skills/status-memory <your-project>/.claude/skills/
```

Your project structure should look like:

```
<your-project>/
└── .claude/
    └── skills/
        └── status-memory/
            └── SKILL.md
```

---

## Use

Run the slash command inside a Cowork or Claude Code session:

```
/status-memory
```

On **first run** the skill will:
- Create `.claude/status/PROJECT_MEMORY.md` in your project
- Patch `CLAUDE.md` to auto-load the memory at every session start

On **subsequent runs** it overwrites `PROJECT_MEMORY.md` in-place with the latest snapshot.

> There is no automatic periodic update — invoke `/status-memory` manually whenever you want a checkpoint (end of session, after a big feature, etc.).

---

## Remove

Delete the skill folder and the generated files:

```bash
rm -rf <your-project>/.claude/skills/status-memory
rm -f  <your-project>/.claude/status/PROJECT_MEMORY.md
```

Then remove the session-start block from `CLAUDE.md` (the lines between `## Session Start — Restore Context` and the following `---`).
