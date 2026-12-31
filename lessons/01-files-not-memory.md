[All lessons](README.md) · [2. The AI checks the AI →](02-ai-checks-ai.md) · [Português](pt/01-files-not-memory.md)

# Lesson 1: The AI forgets. Files remember.

**Yesterday you explained the whole project. Today the chat is empty and you explain it again.**

![A chat bubble crumbles to dust while every line of it is already filed in five labelled drawers: decisions, agenda, troubleshooting, processes and index.](../assets/lessons/01.webp)

**[Watch the video](https://x.com/trustforgesol/status/2130264114123706686)**

## What you learn
How to stop re-explaining your project to an AI agent in every session: the agent keeps its own memory in plain Markdown files on your disk.

## Why it works
A chat has no memory of the last one. A file does. In the project this kit came from, the files hold 587 live decisions, 462 solved errors and 2,106 file paths in one index.

## The shortcut: the plugin, in Claude Code
Do you use Claude Code? Then there is nothing to set up by hand. In the terminal, one line at a time:

```bash
claude plugin marketplace add ZZtopBR/agent-harness-kit
claude plugin install agent-harness-kit
```

Then open Claude Code in your projects folder and say what you want to do. It creates the files from this lesson and starts keeping notes in them. At the end of the day, type "Close." The next day, "Boot."

The plugin is free, open source (MIT license), with no sign-up. Claude Code comes from your own Claude plan. On another tool, or want to see what the plugin does? Follow the steps below.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Create one home for the project</b></summary>

One folder for everything the AI must remember, `C:\AI\`, and one folder inside it for each project. What every project uses stays at the top; what belongs to one project stays in its folder.

<details>
<summary>See an example</summary>

```text
C:\AI\
  index.md             where every file is
  processes.md         how each task is done
  troubleshooting.md   every error and its fix
  my-project\
    agenda.md          what happened, in order
    decisions.md       what you decided
    resume.md          where to pick up next time
```

</details>

</details>

<details>
<summary><b>2. Give each file one job</b></summary>

| File | What goes in | When the agent opens it |
|---|---|---|
| `agenda.md` | what happened, with the time and your own words | at the start of every session, only the end of it |
| `decisions.md` | what you decided, numbered | before asking you anything |
| `troubleshooting.md` | errors with cause and fix | before fixing anything |
| `processes.md` | how each task is done, step by step | before doing the task |
| `index.md` | the path of every file | before looking for one |

**Avoid:** one big `notes.md` with everything. The agent has to read all of it to find one line.

</details>

<details>
<summary><b>3. Start every session with one word: "Boot."</b></summary>

The agent reads the resume note, the end of the agenda and the open plan, and tells you in a few lines where you stopped. Only then does the work begin.

**Avoid:** asking it to read every file. It costs tokens and buries what matters today.

</details>

<details>
<summary><b>4. Write while you work, not at the end</b></summary>

A decision, a correction or an error goes to the agenda at the moment it happens, with the time and your words in quotes. If the chat closes in the middle, nothing is lost.

<details>
<summary>See an example</summary>

```markdown
### 2026-01-15 10:42 - session 12
- Owner, 10:42: "Use the blue layout, not the green one."
- Done: header rebuilt with the blue layout; tests pass (14).
- Open: footer still on the old layout.
```

</details>

</details>

<details>
<summary><b>5. Close every session</b></summary>

One word again: "Close." The agent brings the agenda up to date, numbers the decisions and writes a short resume note for the next session.

<details>
<summary>See an example</summary>

```markdown
# RESUME - 2026-01-15 18:10
## Where we stopped
Header done in the blue layout. Footer still on the old one.
## Pending
1. Footer in the blue layout.
2. Logo file, waiting on the owner.
## Read first next time
- C:\AI\my-project\agenda.md, session 12
```

</details>

</details>

## Set it up (2 steps)
1. Create `C:\AI\my-project\` and save the templates. In the project folder: [agenda.md](../templates/project/agenda.md), [decisions.md](../templates/project/decisions.md) and [resume.md](../templates/project/resume.md). In `C:\AI\`: [index.md](../templates/shared/index.md), [processes.md](../templates/shared/processes.md) and [troubleshooting.md](../templates/shared/troubleshooting.md).
2. Paste this in your project instructions:
```markdown
Your memory is in C:\AI\my-project\. When I say "Boot.", read resume.md and the end of agenda.md, and tell me in five lines where we stopped. Write to agenda.md as things happen, with the time and my words in quotes. When I say "Close.", update agenda.md and decisions.md and rewrite resume.md.
```

<details>
<summary><b>Where do the project instructions live?</b></summary>

| Tool | Where to paste the line |
|---|---|
| Claude Projects (chat) | the project's Instructions |
| Claude Code | `CLAUDE.md` at the root of the project |
| Other coding agents | `AGENTS.md` at the root of the project |

The agent must be able to read and write the files. Claude Code can. In the Claude chat, connect a file tool (an MCP server with access to that folder).

Always the full path: an agent that has to look for a file may not find it. Saved it in another folder? Write that path everywhere it appears (on a Mac: `/Users/you/AI/...`).

</details>

## Template to copy
```markdown
# agenda.md
### 2026-01-15 10:42 - session 12
- Owner, 10:42: "Use the blue layout, not the green one."
- Done: header rebuilt with the blue layout; tests pass (14).
- Open: footer still on the old layout.
```
All the templates: [`templates/`](../templates/). To install the whole kit at once: [README](../README.md).

## Is it working?
Open a new chat in the project and type only "Boot." If the agent tells you something you said yesterday, without you repeating it, it works.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| It says it cannot open the file | The chat has no file tool. Connect one with access to `C:\AI\`, or use Claude Code. |
| The agenda is huge and slow to read | It must read only the end. Move the old months to another file and keep the path in `index.md`. |
| It writes a summary, not what you said | Ask for your words in quotes, with the time. A summary loses the detail you will need. |
| It forgets to write | Say "Close." before leaving. The order has to be in the instructions, not in the chat. |

</details>

---
[All lessons](README.md) · [2. The AI checks the AI →](02-ai-checks-ai.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
