# Lesson 2: Let the AI check the AI's work before you do

## What you learn
A review loop where the agent opens and checks every screen it built before a human looks at it.

## Why it works
Human review time is the expensive part. In one delivery, this loop handled more than 300 items across 7 rounds: each fix came back with a commit, a test and a screenshot.

## Step by step
1. Write the acceptance list as numbered items, one check per line.
2. After building, the agent opens each screen (browser or emulator), compares it with the item and takes a screenshot.
3. For each item it answers only: pass, or fail with what it saw.
4. A fix is not "done" until it has three things: the commit, the test that covers it, the screenshot after.
5. Only then does the list go to the human, who reviews failures and samples the passes.

## Template to copy
```markdown
| # | Item | Result | Commit | Test | Screenshot |
|---|------|--------|--------|------|------------|
| 17 | Save button disabled while the form is invalid | pass | a1b2c3d | test_form_17 | shots/17_after.png |
```
Rule 6 of the kit: check before and after. A tool that says "200 OK" has proven nothing ([rules](../docs/rules.md)).

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
