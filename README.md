![agent-harness-kit: the right way to start a project with Claude](assets/banner.png)

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-f59e0b?style=flat-square&labelColor=161b22"></a>
  <a href="https://github.com/ZZtopBR/agent-harness-kit/actions/workflows/check.yml"><img alt="Checks" src="https://img.shields.io/github/actions/workflow/status/ZZtopBR/agent-harness-kit/check.yml?branch=main&style=flat-square&labelColor=161b22&label=checks"></a>
  <a href="#claude-code-and-similar-agents"><img alt="Claude Code plugin" src="https://img.shields.io/badge/Claude%20Code-plugin-ffcf4a?style=flat-square&labelColor=161b22"></a>
  <a href="#claude-chat"><img alt="Claude chat skills" src="https://img.shields.io/badge/Claude%20chat-skills-ffcf4a?style=flat-square&labelColor=161b22"></a>
  <a href="AGENTS.md"><img alt="AGENTS.md for Cursor, Copilot, Codex" src="https://img.shields.io/badge/AGENTS.md-Cursor%20%C2%B7%20Copilot%20%C2%B7%20Codex-c6ff3d?style=flat-square&labelColor=161b22"></a>
  <img alt="Plain Markdown, no dependencies" src="https://img.shields.io/badge/dependencies-none-8b949e?style=flat-square&labelColor=161b22">
</p>

**The right way to start a project with Claude.** One prompt sets it up. From then on, every session remembers what was decided, what broke and where everything is, and picks up exactly where the last one stopped.

Proven in months of real work: **587** decisions kept, **462** errors on record, **2,106** files indexed. Applied beyond code too: operations, contracts, finance, content.

**New to this? Start with the [13 lessons](lessons/README.md):** each one starts from a problem, shows it solved in a 3D scene, goes step by step and gives you the line to paste. Em português: [as 13 lições](lessons/pt/README.md).

## Install

### Claude Code (and similar agents)

```
/plugin marketplace add ZZtopBR/agent-harness-kit
/plugin install agent-harness-kit@agent-harness-kit
```

Always-on cost: about 355 tokens per session (`claude plugin details`). Then say what you want to build. From the second session on, start with: *"Boot."*

**Cursor, Copilot, Codex:** put this repository anywhere on disk and tell the agent: *"Read AGENTS.md in `<that folder>`. I want to make…"* The kickstart copies `AGENTS.md` into your shared folder, so later sessions find it there.

### Claude chat

claude.ai or Claude Desktop, no terminal:

1. In the left sidebar: **Plugins** → **Add** → **Add marketplace** → **Add from a repository**, and paste `ZZtopBR/agent-harness-kit`.
2. In **Discover**, find `agent-harness-kit` and click **Add**. The five skills come in at once.
3. In a new chat, say what you want: *"I want a webpage for my pet shop, with orders on WhatsApp."* Claude answers with the plan, waits for your OK and guides you step by step.

If it starts building without showing a plan, begin with the word *"Kickstart."*

With a connected folder (Claude Desktop), the files live on disk. On the web, the agent hands them over as downloads for your project's knowledge. Details: [`docs/claude-chat.md`](docs/claude-chat.md).

## How it works

![The cascade: your prompt, kickstart, PROJECT_INSTRUCTIONS and the plan; while working the agent files what you say into decisions, what it does into the agenda and processes, errors into troubleshooting and new files into the index; at close it writes resume.md and the next Boot picks up the next block](assets/cascade.png)

1. **You ask.** *"I want to make a webpage for my shop."* In any chat.
2. **Kickstart proposes** the project, its instructions and the first plan. You approve; it builds one block at a time, shows it and waits for your OK. The structure comes with the kit: nobody asks you about folders.
3. **It works and files everything.** A rule, a choice or a correction goes to `decisions`. What it does goes to the `agenda`, your words verbatim. A task with steps becomes a process. An error goes to `troubleshooting`, shared by all your projects. A new file goes to the `index`.
4. **Close, then Boot.** `resume.md` says where to pick up. The next session reads the files, not the old chat.

The instructions come in two halves. **Part 1, the system**, is the same in every project and is copied, never rewritten. **Part 2, this project**, is written from your first prompt. They stay short; every other file says when it must be read.

## What each file saves you

Measured in real use, December 2026, in one owner's projects.

| File | Level | Without it | With it |
|---|---|---|---|
| `index` | shared | The agent searches the disk every time, and may open a copy or a backup | 2,106 paths in one file. A disk search for one decisions file returned 131 files (copies and backups); the index names the live one |
| `decisions` | project and shared | The agent stops to ask the owner, or guesses | 587 live decisions in one project; the owner reports 30-minute prompts that run without stepping in |
| `agenda` | project | The session ends with the chat; the tool's automatic summary keeps only part | 2,538 lines in one project; work picked up after an automatic summary without asking the owner again |
| `troubleshooting` | shared | Each project solves the same error again | 462 entries, one file for every project; an error in one project was already solved in another project's entry |
| `PROJECT_INSTRUCTIONS` | project | Every session starts from zero | About 2,800 tokens (the empty template) at the start of each session, paid back in the searches and guesses above |

Why not the tool's own memory? Claude Code's auto memory loads the first 200 lines or 25 KB of its index at session start, and it is kept per project and per machine ([docs](https://code.claude.com/docs/en/memory)). It does not reach other projects or other tools, so an error solved in one project stays there. The kit's shared files do.

## What is inside

The memory lives on disk, in two levels: one `shared/` folder for every project, and one folder per project.

```
<ROOT>/
  shared/      index, troubleshooting, processes, tools, accomplishments, decisions (how you work), backups/
  <project>/   PROJECT_INSTRUCTIONS, agenda, decisions, resume, plans/, backups/
  <app>/       code only
```

| File | What it holds | When the agent reads it |
|---|---|---|
| [`skills/`](skills/) | Five skills: harness-kickstart, harness-boot, harness-record, harness-error, harness-close | They trigger by themselves |
| [`chat/`](chat/) | The same five skills as ZIPs for Claude chat | Uploaded once |
| [`AGENTS.md`](AGENTS.md) | The same, for agents without skills | First, always |
| [`templates/project/PROJECT_INSTRUCTIONS.md`](templates/project/PROJECT_INSTRUCTIONS.md) | Instructions in two halves: Part 1, the system (copied, the same in every project); Part 2, this project (written from your first prompt) | Every session |
| [`templates/project/POINTER.md`](templates/project/POINTER.md) | A short block that kickstart adds to `CLAUDE.md` and `AGENTS.md` in the code folder, so every new session finds the memory | Loaded by the tool itself |
| [`templates/project/agenda.md`](templates/project/agenda.md) | Live log; your words verbatim | Tail at boot; written all the time |
| [`templates/project/decisions.md`](templates/project/decisions.md) | This project's rules, numbered, with their origin | Before any rule-bound task |
| [`templates/project/resume.md`](templates/project/resume.md) | Where we stopped, pending items (ran, read or assumed), what to read first | At boot; rewritten at close |
| [`templates/project/plans/`](templates/project/plans/) | Work in progress, by block | At boot, the last block |
| [`templates/shared/decisions.md`](templates/shared/decisions.md) | How you work, in every project | Before any rule-bound task |
| [`templates/shared/troubleshooting.md`](templates/shared/troubleshooting.md) | Errors of every project: symptom, cause, fix, prevention | Before solving any error |
| [`templates/shared/processes.md`](templates/shared/processes.md) | Step by step for recurring tasks, by number | Before the task |
| [`templates/shared/index.md`](templates/shared/index.md) | Where every file is, full paths, one section per project | Before looking for a file |
| [`templates/shared/tools.md`](templates/shared/tools.md) | Tools and servers: use, limits, traps, forbidden | Before the first use of a tool |
| [`templates/shared/accomplishments.md`](templates/shared/accomplishments.md) | What was produced and measured; CV base | When something is worth a CV line |
| [`docs/rules.md`](docs/rules.md) | The 13 rules that make it work, and why | Once, and when in doubt |
| [`docs/claude-chat.md`](docs/claude-chat.md) | Claude chat: install, where the files live | When installing in the chat |
| [`docs/tools-setup.md`](docs/tools-setup.md) | The minimum tools; how to add and test an MCP server | When setting up |
| [`docs/bell.md`](docs/bell.md) | Long jobs notify the agent when they end; [`extras/bell/bell.ps1`](extras/bell/bell.ps1) for Claude Desktop on Windows (optional, not tested in this English form) | Before a job over 2 minutes |
| [`files/test-my-site.md`](files/test-my-site.md) | One file to attach in Claude: it writes the list, tests your page like a customer, fixes and tests again; also [in Portuguese](files/testa-o-meu-site.md) | Before your page meets its first customer |
| [`files/tidy-my-instructions.md`](files/tidy-my-instructions.md) | One file to attach in Claude: it turns long instructions into one page of rules and a few cards, and counts every line so nothing is lost; also [in Portuguese](files/arruma-as-minhas-instrucoes.md) | When your instructions got long |
| [`files/sketch-to-page.md`](files/sketch-to-page.md) | One file to attach in Claude with a photo of your sketch: it lists everything on the paper, asks about what it could not read, builds the page and counts again; also [in Portuguese](files/rabisco-vira-pagina.md) | When your idea is still on paper |
| [`scripts/`](scripts/) | `build_chat_zips.py` rebuilds the chat ZIPs; `check_kit.py` checks skills, plugin, ZIPs and links, on every push | After changing a skill or a template |

## Why it works

- **Progressive disclosure.** The always-loaded instructions stay short; detail lives in files the agent opens only when a trigger says so.
- **One home per fact.** Decisions, errors and procedures each have one file; everything else cites them by number or marker.
- **Edits that cannot destroy history.** Anchored edits, append-only logs and backups before every change.
- **The human decides.** The agent proposes and records; your words, quoted verbatim, are the source of every rule.

## License

MIT. Built by [TrustForge Solutions](https://t-forge.net).

## Follow TrustForge

- Site: https://t-forge.net
- Instagram: https://www.instagram.com/trustforge.solutions/
- TikTok: https://www.tiktok.com/@trustforge.solutions
- X: https://x.com/trustforgesol
- Facebook: https://www.facebook.com/people/TrustForge-Solutions/61596920144091/
- LinkedIn: https://www.linkedin.com/in/luciano-valiera-de-vasconcellos-11b82744/
