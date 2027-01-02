[← 2. The AI checks the AI](02-ai-checks-ai.md) · [All lessons](README.md) · [4. Hands, with an order →](04-hands-for-the-ai.md) · [Português](pt/03-ai-reads-the-design.md)

# Lesson 3: Make the AI read the design file, not a screenshot of it

**You send a screenshot. The AI builds what it thinks it saw.**

![A beam sweeps six dark screens and turns each one into named outlines; the counter shows 3 in the specification and 6 in the design.](../assets/lessons/03.webp)

## Start now: the file that turns your sketch into a page
**[Download `sketch-to-page.md`](../files/sketch-to-page.md)**: open the link, then click **Download raw file** (the down arrow at the top of the text). Free, no sign-up.

1. Sketch your page on paper: words, prices, buttons, drawings. Take a photo from above, in good light.
2. Open a new chat in Claude and attach the photo and the file.
3. Write: **Make it a page.**

Claude numbers everything on the paper, asks about what it couldn't read, waits for your ok, and only then builds. At the end it counts again: the paper and the page must give the same number.

**The case in the video:** Nina, the shop and the napkin are a demonstration; the reading and the page were really done, in Portuguese. Nineteen things on paper, nineteen on the page, and one price covered by a drop that Claude asked about instead of guessing.

**What to expect:** check the list against the paper before you say ok, because it can misread a letter. You get the page on the free plan too. To send it to other people as a link, Claude today [asks for a paid plan](https://support.claude.com/en/articles/9547008-publish-and-share-artifacts); on the free plan, download the page as an HTML file and put it on your own site.

The rest of this lesson is for a design that already lives in a program such as Figma. There a photo won't do: the AI reads the design file as data. The idea is the same: first the list, then the page.

## What you learn
How to have an agent read a design file as data (frames, names, components) and report where the build differs from the specification.

## Why it works
A screenshot hides names and structure. Read as data, one design file with 911 screens was mapped; 630 badly named screens were renamed, and a count in the specification (3) turned out to be 6 in the design.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Read the design as a list</b></summary>

Through its API or a plugin, not as a picture. What you want is a list: page, screen name, size, texts and components used.

<details>
<summary>See an example</summary>

```markdown
| Page | Screen | Size | Texts | Buttons |
|---|---|---|---|---|
| Onboarding | Onboarding/Step 1 | 390 x 844 | 6 | 1 |
| Onboarding | Onboarding/Step 2 | 390 x 844 | 5 | 2 |
```

</details>

</details>

<details>
<summary><b>2. Ask for the inventory first, no opinions</b></summary>

"What is here?" comes before "what is wrong?". How many screens, on which pages, with which names. You check the count before trusting the rest.

**Avoid:** asking for everything in one request. An opinion given before the count hides the screens it did not read.

</details>

<details>
<summary><b>3. Compare it with the specification</b></summary>

The agent puts the inventory next to the written specification and lists only the differences, each one with the name of the screen.

<details>
<summary>See an example</summary>

```markdown
| Screen in spec | Frame in design | Difference |
|---|---|---|
| Onboarding (3 steps) | Onboarding/Step 1..6 | spec says 3, design has 6 |
```

</details>

</details>

<details>
<summary><b>4. Fix the names before building</b></summary>

"Frame 482" says nothing. "Onboarding/Step 3" says where it belongs. The build inherits the names, so they are fixed in the design, before the first line of code.

</details>

<details>
<summary><b>5. Compare again when the design changes</b></summary>

Keep each inventory with its date. When the designer changes the file, the agent compares the new list with the old one and tells you only what entered, left or changed.

</details>

## Set it up (2 steps)
1. Get the design as data. For Figma, use [figma-mapper](https://github.com/ZZtopBR/figma-mapper): it writes one JSON file per page, with the screens, the texts and the links between them. Save it in `C:\AI\my-project\design\`, next to the specification.
2. Paste this in the chat, with the paths:
```markdown
Read the design in C:\AI\my-project\design\ as data. First give me the inventory: pages, screens and names, with the count. No opinions yet. Then compare it with C:\AI\my-project\specification.md and list only the differences: what the spec says, what the design has and the name of the screen.
```

## Template to copy
```markdown
| Screen in spec | Frame in design | Difference |
|----------------|-----------------|------------|
| Onboarding (3 steps) | Onboarding/Step 1..6 | spec says 3, design has 6 |
```

## Is it working?
Count the screens of one page yourself and compare with the inventory. If the number matches, the rest of the list can be trusted. If not, the agent did not read everything.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| It describes the screens instead of listing them | It is looking at pictures. Give it the exported data, not images. |
| The list stops halfway | The file is too big for one reading. Go page by page and ask for the count at the end of each one. |
| Everything shows up as a difference | Names in the design and in the specification do not match. Do the step of the names first. |

</details>

Tool: https://github.com/ZZtopBR/figma-mapper

---
[← 2. The AI checks the AI](02-ai-checks-ai.md) · [All lessons](README.md) · [4. Hands, with an order →](04-hands-for-the-ai.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
