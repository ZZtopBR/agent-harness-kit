[← 8. The audit](08-ai-audits-the-delivery.md) · [All lessons](README.md) · [10. Numbered decisions →](10-numbered-decisions.md) · [Português](pt/09-ai-listens-for-you.md)

# Lesson 9: The AI listens to hours of video for you

**Three hours recorded. The best minute is in there, and nobody is going to watch it all again.**

![Hours of sound run through a reader; one stretch lights up, rises out of the line and comes out framed, with its start time and length.](../assets/lessons/09.webp)

## What you learn
How to turn hours of recorded video into a word-by-word transcript and a short list of the best moments.

## Why it works
Nobody rewatches three hours to find one minute. With a transcript that has a time for every word, the agent can point to the best passages of up to 60 seconds.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Transcribe with a time for every word</b></summary>

On your own machine, so the recording never leaves it: Claude receives only the text. The time of each word is what lets the cut be made later without anyone hunting for it.

A long recording takes a while: a 23-minute class took 13 minutes on an ordinary laptop. Claude says the work goes on; when you ask "is it ready?", it tells how much it has heard so far. Leave the app open.

**Avoid:** a transcript with one time per paragraph. It says what was said, not where to cut.

</details>

<details>
<summary><b>2. Ask for passages that stand alone</b></summary>

A claim, a reason and an ending, up to 60 seconds. Someone who did not see the rest has to understand it.

<details>
<summary>See an example</summary>

| Does not stand alone | Stands alone |
|---|---|
| "...and that is why the other one is better." | "Everyone buys the bigger one. It breaks first. Here is why." |

</details>

</details>

<details>
<summary><b>3. Ask for start, end and the exact words</b></summary>

Every suggestion comes with the three. The exact words let you judge by reading, without opening the video.

<details>
<summary>See an example</summary>

```markdown
| Start | End | Seconds | First words | Why it stands alone |
|-------|-----|---------|-------------|---------------------|
| 00:41:07 | 00:41:52 | 45 | "The mistake everyone makes is..." | claim, example, close |
```

</details>

</details>

<details>
<summary><b>4. You pick, the cut comes from the times</b></summary>

You choose from the table. The cut is made from the start and end times, not by hand, and it always lands on the edge of a word, never in the middle.

</details>

<details>
<summary><b>5. Listen to the edges</b></summary>

Before publishing, hear the first and the last second of each cut. If it feels tight or something is left over, change the time and cut again.

</details>

## Set it up (4 steps)
You need the Claude app on your computer (Windows or Mac). The tool is free, with no sign-up.
1. Download [video-tools.mcpb](https://github.com/ZZtopBR/video-tools-mcp/raw/main/desktop-extension/video-tools.mcpb). It is one file, with the tool inside.
2. Open the file. Claude shows a window: click **Install** and choose the folder where your recordings are. (If nothing opens: in the app, **Settings > Extensions > Advanced settings > Install Extension...** and pick the file.)
3. Use a short, one-minute video the first time. Only then does it download the program that listens (Whisper), which is large.
4. Put your recording in the folder and paste this in the chat, with the name of the video:
```markdown
Transcribe interview.mp4 with the times. Then find the passages of up to 60 seconds that stand alone: a claim, a reason and an ending. Give me a table with start, end, seconds, first words and why it stands alone, best first. Quote the exact words. Do not cut anything before I choose.
```

## Template to copy
```markdown
| Start | End | Seconds | First words | Why it stands alone |
|-------|-----|---------|-------------|---------------------|
| 00:41:07 | 00:41:52 | 45 | "The mistake everyone makes is..." | claim, example, close |
```

## Is it working?
Take one line of the table, go to that time in the video and listen. The words have to be the ones in the table, at that second.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| Claude says it is still transcribing | That is normal with a long recording. Ask "is it ready?" in a few minutes, without closing the app. |
| Names come out wrong in the transcript | Give it the list of names and terms before it starts, and ask it to correct only those. |
| Every suggestion sounds the same | Ask for five on different subjects, each with a different opening. |
| The cut starts in the middle of a sentence | Ask it to start at the first word of the sentence, using the time of that word. |

</details>

Tool: https://github.com/ZZtopBR/video-tools-mcp

---
[← 8. The audit](08-ai-audits-the-delivery.md) · [All lessons](README.md) · [10. Numbered decisions →](10-numbered-decisions.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
