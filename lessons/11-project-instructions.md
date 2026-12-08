# Lesson 11: Project instructions: what they buy you and what they cost

## What you learn
What to put in a Claude Project's instructions, what to keep out, and what it costs.

## What they buy you
1. Every chat in the project starts already knowing the rules. You do not paste them.
2. The agent knows where each kind of fact lives before it reads a single file.
3. Rules hold across sessions and across people working in the same project.

## What they cost
The instructions go along with every conversation in the project. Long instructions mean more tokens in every chat, used or not. So they hold rules and a map, never content.

## Step by step
1. Put in: who decides, the rules of every session, the table of "where each thing lives", the boot and the close.
2. Keep out: facts, history, decisions, how-tos. Those live in files the agent opens when the subject comes up.
3. Write each rule once. A rule in two places will be edited in one.
4. When a rule changes, change the instructions, and date the version at the top.
5. Measure before you grow them: the kit's kickstart tells you what the instructions cost in tokens before you approve them.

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

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
