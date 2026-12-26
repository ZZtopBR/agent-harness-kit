[← 9. Hours of video](09-ai-listens-for-you.md) · [All lessons](README.md) · [11. Project instructions →](11-project-instructions.md) · [Português](pt/10-numbered-decisions.md)

# Lesson 10: Numbered decisions: the AI stops asking

**The AI asks you today what you already answered last week.**

![A question rolls up to a closed gate; plate APP-12 comes down, the gate opens and the question goes through without anyone being called.](../assets/lessons/10.webp)

**[Watch the video](https://x.com/trustforgesol/status/2130981993923948828)**

## What you learn
How to record your decisions so the agent applies them instead of asking again.

## Why it works
An agent without your rules either stops to ask or guesses. With 587 live decisions in one project, the owner reports 30-minute prompts that run without stepping in.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Keep every decision in one file</b></summary>

`decisions.md`. Each decision has a number, the date and your own words, in quotes. The words matter: they settle any doubt about what you meant.

<details>
<summary>See an example</summary>

```markdown
### APP-12 (2026-01-15)
Owner: "Nothing is sent in my name without my order."
How to apply: every sending tool asks for the order text.
```

</details>

</details>

<details>
<summary><b>2. Take the number from the table</b></summary>

Numbers come only from a "next free number" table in the same file, and the table moves in the same edit. Two sessions never create the same number.

<details>
<summary>See an example</summary>

```markdown
| Topic | Next free number |
|-------|------------------|
| App   | APP-13 |
```

</details>

</details>

<details>
<summary><b>3. Cite the number, never copy the text</b></summary>

Plans, processes and the agenda say "APP-12". When the decision changes, it changes in one place.

**Avoid:** pasting the rule in five files. Four of them will keep the old version.

</details>

<details>
<summary><b>4. Remove what no longer holds</b></summary>

A decision that was replaced leaves the file. If the old one stays, the agent finds both and picks one.

</details>

<details>
<summary><b>5. Keep discussions out</b></summary>

Something still being discussed is not a decision. It goes to the agenda. It becomes a decision when you say so.

</details>

## Set it up (2 steps)
1. Save [decisions.md](../templates/project/decisions.md) as `C:\AI\my-project\decisions.md` and write the five things you are tired of answering.
2. Paste this in your project instructions:
```markdown
My decisions are in C:\AI\my-project\decisions.md. Before asking me anything, search there. If the answer is there, apply it and cite the number. When I decide something new, write it there first: next free number, date, my words in quotes and how to apply it. What is still being discussed is not a decision.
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
| Topic | Next free number |
|-------|------------------|
| App   | APP-13 |

### APP-12 (2026-01-15)
Owner: "Nothing is sent in my name without my order."
How to apply: every sending tool asks for the order text.
```
Template file: [`templates/project/decisions.md`](../templates/project/decisions.md).

## Is it working?
Ask for something a decision already covers. The agent has to do it your way and cite the number, without asking.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| It still asks | The decision is written as a story. Put the rule in one sentence, with "How to apply" under it. |
| Two decisions contradict each other | The new one replaces the old one. Ask it to search the file before writing a new one. |
| The file grew too long | Group by topic, with an index at the top. The agent opens only the topic it needs. |

</details>

---
[← 9. Hours of video](09-ai-listens-for-you.md) · [All lessons](README.md) · [11. Project instructions →](11-project-instructions.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
