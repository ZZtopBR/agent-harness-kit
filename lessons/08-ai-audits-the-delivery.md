[← 7. The inbox](07-ai-does-the-boring-part.md) · [All lessons](README.md) · [9. Hours of video →](09-ai-listens-for-you.md) · [Português](pt/08-ai-audits-the-delivery.md)

# Lesson 8: The AI audits what was really delivered

**The specification says one thing. The server runs another. Nobody noticed.**

![The outline of what was promised slides over what was built, and six blocks light up where the two do not match.](../assets/lessons/08.webp)

**[Watch the video](https://x.com/trustforgesol/status/2130407031156707659)**

## What you learn
How to use an agent to compare what a specification promised with what actually exists in the servers and the code.

## Why it works
No person reads the specification, the task board, the servers and the repositories in one sitting. An agent can. In one audit it found the database in use differed from the specification in six services.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Give read-only access to the four sources</b></summary>

Specification, task board, servers and repositories. Reading only: an audit that can change things is no longer an audit.

</details>

<details>
<summary><b>2. Ask for an inventory of each source</b></summary>

Separately, and with where each fact was read. What the specification asks for, what the board says is finished, what is running, what is in the code.

**Avoid:** going straight to "what is missing?". Without the four lists, the agent compares what it remembers.

</details>

<details>
<summary><b>3. Ask for the table of differences</b></summary>

Promised, found, evidence. One line for each difference, and nothing about what matches.

<details>
<summary>See an example</summary>

```markdown
| Item | Specification says | Found | Evidence |
|------|--------------------|-------|----------|
| orders service database | PostgreSQL | MongoDB | config/orders.yaml line 12 |
```

</details>

</details>

<details>
<summary><b>4. No evidence, no line</b></summary>

Every line carries its evidence: the file and the line, the output of a command, a link. Anyone on the team can open it and see the same thing.

</details>

<details>
<summary><b>5. Decide what each difference means</b></summary>

That part is yours. A difference can be a mistake, a change agreed in a meeting or a specification that got old. The agent does not judge intent.

</details>

<details>
<summary><b>6. Save it as one status file</b></summary>

In the repository (for example `project_status.md`), dated, with an owner for every open line. It is updated every time the audit runs.

<details>
<summary>See an example</summary>

```markdown
# Project status (updated 2026-12-08)
| Item | Status | Owner | Evidence | Updated |
|------|--------|-------|----------|---------|
| report screen | never built | Ana | no route /reports in the front end | 2026-12-08 |
| e-mail alerts | wrong | Bruno | sends on create, spec says on approve | 2026-12-08 |
```

</details>

</details>

<details>
<summary><b>7. Make every teammate's agent read it</b></summary>

Before any work starts. Everyone, and every agent, starts from the same picture.

</details>

## Set it up (2 steps)
1. Paste this in the chat of the agent that has access to the four sources:
```markdown
Audit the delivery, reading only. First make four separate inventories: specification, task board, servers and repositories, with where you read each fact. Then give me one table with only the differences: item, promised, found, evidence. No evidence, no line. Do not judge why. Save it as project_status.md, with the date and an owner for each open line.
```
2. Paste this in the project instructions of each person on the team:
```markdown
Before any task, read project_status.md and tell me which open line my task belongs to.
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
The table of differences:
```markdown
| Item | Specification says | Found | Evidence |
|------|--------------------|-------|----------|
| orders service database | PostgreSQL | MongoDB | config/orders.yaml line 12 |
```
The status file every teammate's agent reads:
```markdown
# Project status (updated 2026-12-08)
| Item | Status | Owner | Evidence | Updated |
|------|--------|-------|----------|---------|
| report screen | never built | Ana | no route /reports in the front end | 2026-12-08 |
| e-mail alerts | wrong | Bruno | sends on create, spec says on approve | 2026-12-08 |
```

## Is it working?
Pick three lines of the table and open the evidence of each one. If the three lead to what the line says, trust the table. If one does not, the agent goes back to the inventory.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| The table has fifty lines | Group by what stops a customer first. The rest waits for the next audit. |
| Someone feels accused | The table says what was found, not who is to blame. Let the owner of the line write what happened. |
| The file got old | Put the audit in the calendar. A status file with last month's date is a specification, not a status. |

</details>

---
[← 7. The inbox](07-ai-does-the-boring-part.md) · [All lessons](README.md) · [9. Hours of video →](09-ai-listens-for-you.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
