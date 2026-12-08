# Lesson 1: The AI forgets. Files remember.

## What you learn
How to stop re-explaining your project to an AI agent in every session: the agent keeps its own memory in plain Markdown files on your disk.

## Why it works
A chat has no memory of the last one. A file does. In the project this kit came from, the files hold 587 live decisions, 462 solved errors and 2,106 file paths in one index.

## Step by step
1. Create one folder for the project and one `shared` folder for what every project uses.
2. Give the agent five files: `decisions.md`, `agenda.md`, `troubleshooting.md`, `processes.md`, `index.md`.
3. Start every session with one word: *"Boot."* The agent reads the tail of the agenda and the open plan before doing anything.
4. End every session by asking it to close: agenda up to date, decisions numbered, a short resume note for next time.

## Template to copy
```markdown
# agenda.md
### 2026-01-15 10:42 - session 12
- Owner, 10:42: "Use the blue layout, not the green one."
- Done: header rebuilt with the blue layout; tests pass (14).
- Open: footer still on the old layout.
```
Full templates: [`templates/`](../templates/). Install: [README](../README.md).

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: https://x.com/trustforgesol/status/2130264114123706686
