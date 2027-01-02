[← 10. Numbered decisions](10-numbered-decisions.md) · [All lessons](README.md) · [12. The same mistake →](12-same-mistake-never-twice.md) · [Português](pt/11-project-instructions.md)

# Lesson 11: Project instructions: what they buy you and what they cost

**You pasted everything into the instructions. Now every chat costs more, and it still misses the rule that matters.**

![A scale: a thin card with rules and a map balances the cost; when documents pile on it, the scale drops and the token meter fills up.](../assets/lessons/11.webp)

## Start now: the file that tidies up your instructions
**[Download `tidy-my-instructions.md`](../files/tidy-my-instructions.md)**: open the link, then **Download raw file** (the down arrow at the top of the text). Free, no sign-up.

1. Open a new chat in Claude and attach the file.
2. Attach or paste your instructions, just as they are. Don't have any yet? Tell it, in any order, how you like things done.
3. Write: **Tidy up my instructions with this file.**

Claude numbers every line and asks one question of each: does this apply in every chat? What always applies becomes one page of rules. What applies only sometimes goes on a card, in your own words. At the end it shows the line count, which has to close at zero lost, and tells you where things go: the page in your Project's instructions, the cards in its files. The free Claude plan has Projects too, [up to five](https://support.claude.com/en/articles/9517075-what-are-projects).

**The case in the video:** Tania and her guesthouse are made up; the sorting was really done. 164 lines became twelve rules and five cards, and no line was lost.

**What to expect:** the page helps a lot, but it can't guarantee everything. Read anything that must not go wrong before you send it. In chat, [the Project's files also count](https://support.claude.com/en/articles/11473015-retrieval-augmented-generation-rag-for-projects) toward what Claude reads in each conversation: the cards keep things in order, they don't make it cheaper.

The rest of this lesson shows how to do the same in a bigger project, with one file per subject.

## What you learn
What to put in a Claude Project's instructions, what to keep out, and what it costs.

## What they buy you
1. Every chat in the project starts already knowing the rules. You do not paste them.
2. The agent knows where each kind of fact lives before it reads a single file.
3. Rules hold across sessions and across people working in the same project.

## What they cost
The instructions go along with every conversation in the project. Long instructions mean more tokens in every chat, used or not. So they hold rules and a map, never content.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Put in the rules and the map</b></summary>

Who decides, the rules of every session, the table of "where each thing lives", how a session starts and how it ends.

<details>
<summary>See an example</summary>

| What | Where it lives |
|---|---|
| decisions | `C:\AI\my-project\decisions.md` |
| what happened | `C:\AI\my-project\agenda.md` |
| errors and fixes | `C:\AI\troubleshooting.md` |
| how each task is done | `C:\AI\processes.md` |

</details>

</details>

<details>
<summary><b>2. Keep the content out</b></summary>

Facts, history, decisions and how-tos live in files the agent opens when the subject comes up.

<details>
<summary>See an example</summary>

| In the instructions | In a file |
|---|---|
| "Before asking, search decisions.md" | the 40 decisions |
| "Any error: search troubleshooting.md first" | the errors |
| "Nothing is sent without my order" | the story of why |

</details>

</details>

<details>
<summary><b>3. Write each rule once</b></summary>

A rule in two places will be edited in one. If the instructions already say it, the other files only point to it.

</details>

<details>
<summary><b>4. Change the version, with the date</b></summary>

When a rule changes, change the instructions and put the date at the top. The old rule comes out; the new one is not written under it.

**Avoid:** adding "IMPORTANT" and capital letters. If everything is important, nothing is.

</details>

<details>
<summary><b>5. Measure before you let them grow</b></summary>

The kit's kickstart tells you what the instructions cost in tokens before you approve them. A rule nobody used in a month is a candidate to leave.

</details>

## Set it up (2 steps)
1. Copy [PROJECT_INSTRUCTIONS.md](../templates/project/PROJECT_INSTRUCTIONS.md) and fill in the parts between `< >`: purpose, who decides, where each thing lives.
2. Already have long instructions? Paste this in the chat first:
```markdown
Read my project instructions and split them in two lists: what is a rule or a map, and what is content (facts, history, how-tos). For each piece of content, tell me which file in C:\AI\ it should go to. Show me the short version before changing anything.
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
# PROJECT INSTRUCTIONS - <project> (version of <date>)
## Purpose            - two lines
## Who is who         - who decides, who executes
## Source of truth    - table: decisions -> decisions.md, sessions -> agenda.md, errors -> troubleshooting.md
## Rules of every session
## Boot               - what to read, in order
## Close              - what must be up to date before the session ends
```
Full template: [`templates/project/PROJECT_INSTRUCTIONS.md`](../templates/project/PROJECT_INSTRUCTIONS.md). Chat setup: [docs/claude-chat.md](../docs/claude-chat.md).

## Is it working?
Open a new chat and ask: "Where do my decisions live, and what must you never do without my order?" It has to answer right, without opening a file.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| It ignores a rule | The rule is buried or written twice in different ways. Leave one sentence, saying what to do. |
| The instructions keep growing | Every new line pays rent in every chat. Ask: is it a rule, or is it content? |
| It does not find the files | The map has names without paths. Write the full path, starting from `C:\`. |

</details>

---
[← 10. Numbered decisions](10-numbered-decisions.md) · [All lessons](README.md) · [12. The same mistake →](12-same-mistake-never-twice.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
