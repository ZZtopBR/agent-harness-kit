# Lesson 9: The AI listens to hours of video for you

## What you learn
How to turn hours of recorded video into a word-by-word transcript and a short list of the best moments.

## Why it works
Nobody rewatches three hours to find one minute. With a transcript that has a time for every word, the agent can point to the best passages of up to 60 seconds.

## Step by step
1. Transcribe with word-level times, on your own machine.
2. Ask the agent for passages that stand alone: a claim, a reason, an ending.
3. Each suggestion comes with start, end and the exact words.
4. You pick. The cut is made from the times, not by hand.

## Template to copy
```markdown
| Start | End | Seconds | First words | Why it stands alone |
|-------|-----|---------|-------------|---------------------|
| 00:41:07 | 00:41:52 | 45 | "The mistake everyone makes is..." | claim, example, close |
```
Tool: https://github.com/ZZtopBR/video-tools-mcp

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
