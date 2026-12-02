# agent-harness-kit

**A file-based memory for AI agents that work on the same project for months.** Templates, rules and an `AGENTS.md` that any coding agent (Claude, Copilot, Cursor, Codex) can follow to set the system up and keep it.

An AI agent forgets everything between sessions. Without a system around it, every session starts from zero and repeats old mistakes. This kit is that system, extracted from real use: it has carried one-person, human + AI projects across hundreds of sessions, with a log of 760+ numbered decisions and an error base of about 350 entries, the agent's own mistakes among them. It was applied beyond code: operations, contracts, finance and content.

## The idea

A short **always-loaded layer** (rules, a trigger table and a map) discloses the rest progressively. Every other file says when it must be read, and the files are the system of record.

```mermaid
flowchart TB
    I[PROJECT_INSTRUCTIONS<br/>always loaded: rules, triggers, map] --> B[Boot: agenda tail, resume, active plan]
    I --> T{Trigger}
    T -- error --> TS[troubleshooting]
    T -- recurring task --> P[processes]
    T -- a rule --> D[decisions]
    T -- a file --> X[index]
    W[Work] --> A[agenda: live log, owner's words verbatim]
    W --> D
    W --> TS
    W --> AC[accomplishments: CV fact base]
    C[Close] --> R[resume: where to pick up]
```

## What is inside

| File | What it holds | When the agent reads it |
|---|---|---|
| [`AGENTS.md`](AGENTS.md) | How to set up and keep the harness | First, always |
| [`templates/PROJECT_INSTRUCTIONS.md`](templates/PROJECT_INSTRUCTIONS.md) | Purpose, folders, principles, boot, triggers, closing | Every session |
| [`templates/agenda.md`](templates/agenda.md) | Live log; the owner's words verbatim | Tail at boot; written all the time |
| [`templates/decisions.md`](templates/decisions.md) | Numbered rules with their origin; next-number table | Before any rule-bound task |
| [`templates/troubleshooting.md`](templates/troubleshooting.md) | Errors: symptom, cause, fix, prevention | Before solving any error |
| [`templates/processes.md`](templates/processes.md) | Step-by-step for recurring tasks, by number | Before the task |
| [`templates/index.md`](templates/index.md) | Where every file is, full paths | Before looking for a file |
| [`templates/accomplishments.md`](templates/accomplishments.md) | What was produced and measured; CV base | When something is worth a CV line |
| [`templates/tools.md`](templates/tools.md) | Tools and servers: use, limits, traps | Before the first use of a tool |
| [`templates/resume.md`](templates/resume.md) | Context, pending items, what to read first | At boot; rewritten at close |
| [`docs/rules.md`](docs/rules.md) | The ten rules that make it work, and why | Once, and when in doubt |

## Use it

1. Copy this repository's `AGENTS.md` and `templates/` into your project.
2. Tell your agent: *"Read AGENTS.md and set up the harness for this project."*
3. Answer what it asks about the project. From then on, start every session with: *"Boot."*

No code, no dependencies: plain Markdown that any agent can read and edit.

## Why it works

- **Progressive disclosure.** The always-loaded layer stays short; detail lives in files the agent opens only when a trigger says so.
- **One home per fact.** Decisions, errors and procedures each have one file; everything else cites them by number or marker.
- **Edits that cannot destroy history.** Anchored edits, append-only logs and backups before every change.
- **The human decides.** The agent proposes and records; the owner's words, quoted verbatim, are the source of every rule.

## License

MIT. Built by [TrustForge Solutions](https://t-forge.net).