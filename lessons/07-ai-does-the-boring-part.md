# Lesson 7: Let the AI do the boring part: reading the inbox

## What you learn
How to have an agent read your mailboxes on a schedule and tell you only what needs you.

## Why it works
Reading everything to find the three messages that matter is the boring part. Here an agent reads the mailboxes every 15 minutes and only raises what needs an answer.

## Step by step
1. Give read-only access first. Sending stays with you.
2. Define the classes in writing: needs answer, deadline, just information, noise.
3. The agent writes one line per message: who, what they want, by when.
4. Only the first two classes notify you.
5. A reply is drafted, shown, and sent only on your order.

## Template to copy
```markdown
| When | From | Class | What they want | By when |
|------|------|-------|----------------|---------|
| 09:15 | recruiter | needs answer | availability for a call | Friday |
```
Tool: https://github.com/ZZtopBR/job-email-triage

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
