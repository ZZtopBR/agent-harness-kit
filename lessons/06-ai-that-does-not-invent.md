# Lesson 6: The AI that does not invent

## What you learn
How to stop an agent from filling gaps with made-up facts when it writes in your name.

## Why it works
An invented date in a form or a CV is worse than an empty field. The rule that worked: a question without an answer on file goes up to the human.

## Step by step
1. Keep one file of facts (a single source): names, dates, numbers, your standard answers.
2. The agent may only answer from that file or from your words in the conversation.
3. No match: it does not guess. It lists the question as pending and moves on.
4. Your answer goes into the file, so the question is asked once.
5. Long free text (a cover letter, a summary) is never saved as a permanent answer.

## Template to copy
```markdown
## Pending - needs the owner
1. "How many years of experience with X?" - not in the facts file. Asked by: form 12, field 4.
```
Rule 3 of the kit: every fact has one home ([rules](../docs/rules.md)).

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
