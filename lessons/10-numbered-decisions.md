# Lesson 10: Numbered decisions: the AI stops asking

## What you learn
How to record your decisions so the agent applies them instead of asking again.

## Why it works
An agent without your rules either stops to ask or guesses. With 587 live decisions in one project, the owner reports 30-minute prompts that run without stepping in.

## Step by step
1. One file, `decisions.md`. Each decision has a number, the date and your own words, quoted.
2. Numbers come only from a "next free number" table in the same file, and the table moves in the same edit.
3. Other files cite the number. They never copy the text.
4. A decision that no longer holds is removed, not left to contradict the new one.
5. Something still being discussed is not a decision. It goes to the agenda.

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

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: https://x.com/trustforgesol/status/2130981993923948828
