# agent-harness-kit

**A file-based memory for AI agents that work on the same project for months.** Templates, rules and an `AGENTS.md` that any coding agent (Claude, Copilot, Cursor, Codex) can follow to set the system up and keep it.

An AI agent forgets everything between sessions. Without a system around it, every session starts from zero and repeats old mistakes. This kit is that system, extracted from real use: it has carried one-person, human + AI projects across hundreds of sessions, with 587 live decisions in its largest project and one error base of 462 entries shared by all of them, the agent's own mistakes among them. It was applied beyond code: operations, contracts, finance and content.

## The idea

Everything starts with your prompt: *"I want to make a webpage for my shop."* The structure and the files come with the kit. The agent works as it always does; the kit tells it where each piece of the output goes, and each file, once filled, creates the next.

```mermaid
flowchart TB
    P[Your prompt] --> K[Kickstart: proposes the project, its instructions and the first plan]
    K --> I[PROJECT_INSTRUCTIONS<br/>loaded every session: Part 1 the system, Part 2 this project]
    K --> PL[plan, in blocks]
    S[What you say] -- a rule, a choice, a correction --> D[decisions]
    W[What the agent does] --> A[agenda: live log, your words verbatim]
    W -- a task with steps --> PR[processes]
    W -- an error --> TS[troubleshooting]
    W -- a file --> X[index]
    C[Close] --> R[resume] --> B[Next boot: next block]
```

The always-loaded instructions stay short; every other file says when it must be read, and the files are the system of record.

## What is inside

The memory lives on disk, in two levels: one `shared/` folder for every project, and one folder per project.

```
<ROOT>/
  shared/      index, troubleshooting, processes, tools, accomplishments, decisions (how the owner works), backups/
  <project>/   PROJECT_INSTRUCTIONS, agenda, decisions, resume, plans/, backups/
  <app>/       code only
```

| File | What it holds | When the agent reads it |
|---|---|---|
| [`AGENTS.md`](AGENTS.md) | How to set up and keep the harness, for any agent | First, always |
| [`skills/`](skills/) | Five Claude Code skills: harness-kickstart, harness-boot, harness-record, harness-error, harness-close | They trigger by themselves |
| [`templates/project/PROJECT_INSTRUCTIONS.md`](templates/project/PROJECT_INSTRUCTIONS.md) | Instructions in two halves: Part 1, the system (copied, the same in every project); Part 2, this project (written from the owner's first prompt) | Every session |
| [`templates/project/POINTER.md`](templates/project/POINTER.md) | A short block that kickstart adds to `CLAUDE.md` and `AGENTS.md` in the code folder, so every new session finds the harness | Loaded by the tool itself |
| [`templates/project/agenda.md`](templates/project/agenda.md) | Live log; the owner's words verbatim | Tail at boot; written all the time |
| [`templates/project/decisions.md`](templates/project/decisions.md) | Numbered rules with their origin; next-number table | Before any rule-bound task |
| [`templates/project/resume.md`](templates/project/resume.md) | Where we stopped, pending items (ran, read or assumed), what to read first | At boot; rewritten at close |
| [`templates/shared/troubleshooting.md`](templates/shared/troubleshooting.md) | Errors of every project: symptom, cause, fix, prevention; rules for several projects writing in one file | Before solving any error |
| [`templates/shared/processes.md`](templates/shared/processes.md) | Step-by-step for recurring tasks, by number | Before the task |
| [`templates/shared/index.md`](templates/shared/index.md) | Where every file is, full paths, one section per project | Before looking for a file |
| [`templates/shared/tools.md`](templates/shared/tools.md) | Tools and servers: board, use, limits, traps, forbidden | Before the first use of a tool |
| [`templates/shared/accomplishments.md`](templates/shared/accomplishments.md) | What was produced and measured; CV base | When something is worth a CV line |
| [`templates/shared/decisions.md`](templates/shared/decisions.md) | How the owner works, in every project: numbered rules with their origin | Before any rule-bound task |
| [`docs/rules.md`](docs/rules.md) | The 13 rules that make it work, and why | Once, and when in doubt |
| [`docs/tools-setup.md`](docs/tools-setup.md) | The minimum tools; how to add and test an MCP server | When setting up |
| [`docs/bell.md`](docs/bell.md) | Long jobs notify the agent when they end; [`extras/bell/bell.ps1`](extras/bell/bell.ps1) for Claude Desktop on Windows (optional, not tested in this English form) | Before a job over 2 minutes |

## What each file saves you

Measured in real use, December 2026, in one owner's projects.

| File | Level | Without it | With it |
|---|---|---|---|
| `index` | shared | The agent searches the disk every time, and may open a copy or a backup | 2,106 paths in one file. A disk search for one decisions file returned 131 files (copies and backups); the index names the live one |
| `decisions` | project | The agent stops to ask the owner, or guesses | 587 live decisions in one project; the owner reports 30-minute prompts that run without stepping in |
| `agenda` | project | The session ends with the chat; the tool's automatic summary keeps only part | 2,538 lines in one project; work picked up after an automatic summary without asking the owner again |
| `troubleshooting` | shared | Each project solves the same error again | 462 entries, one file for every project; an error in one project was already solved in another project's entry |
| `PROJECT_INSTRUCTIONS` | project | Every session starts from zero | About 2,800 tokens (the empty template) at the start of each session, paid back in the searches and guesses above |

Why not the tool's own memory? Claude Code's auto memory loads the first 200 lines or 25 KB of its index at session start, and it is kept per project and per machine ([docs](https://code.claude.com/docs/en/memory)). It does not reach other projects or other tools, so an error solved in one project stays there. The kit's shared files do.

## Use it

**Claude Code** (the five skills install as a plugin):
```
/plugin marketplace add ZZtopBR/agent-harness-kit
/plugin install agent-harness-kit@agent-harness-kit
```
Always-on cost: about 458 tokens per session, as projected by `claude plugin details`.

Then, in any chat, say what you want to build. The kickstart proposes the project; once you approve, it creates the files. From then on, start every session with: *"Boot."*

**Any other agent** (Copilot, Cursor, Codex): put this repository anywhere on disk and tell the agent: *"Read AGENTS.md in `<that folder>`. I want to make…"* Kickstart copies `AGENTS.md` into `<ROOT>/shared/`, so later sessions find it there.

No dependencies: plain Markdown that any agent can read and edit. The bell script is optional.

## Why it works

- **Progressive disclosure.** The always-loaded layer stays short; detail lives in files the agent opens only when a trigger says so.
- **One home per fact.** Decisions, errors and procedures each have one file; everything else cites them by number or marker.
- **Edits that cannot destroy history.** Anchored edits, append-only logs and backups before every change.
- **The human decides.** The agent proposes and records; the owner's words, quoted verbatim, are the source of every rule.

## License

MIT. Built by [TrustForge Solutions](https://t-forge.net).