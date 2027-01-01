[← 1. Files that remember](01-files-not-memory.md) · [All lessons](README.md) · [3. Reading the design →](03-ai-reads-the-design.md) · [Português](pt/02-ai-checks-ai.md)

# Lesson 2: Let the AI check the AI's work before you do

**The AI says it is done. You open the screen and the button does nothing.**

![Screens pass on a conveyor under a scanner: the good ones get a check mark, the broken one is lifted off the line and sent back.](../assets/lessons/02.webp)

## Start now: the file that teaches Claude to test
**[Download `test-my-site.md`](../files/test-my-site.md)**: open the link, then choose **Download raw file** (the down arrow above the text). Free, with no sign-up.

1. Open a new conversation in Claude and attach the file.
2. Attach your page too. Don't have one yet? Say in one sentence what page you want.
3. Write: **Test my site with this file.**

Claude writes twenty things that must work, opens the page at phone size, tests them one by one, fixes what failed and tests all twenty again. The list from Nilo's Barbershop, the case in the video, is in the file as an example.

**What to expect:** Claude tests what is on the list; read it and add what your customers use most. If your Claude has no browser to open the page, it says so and hands you the short list of what to check on your phone.

The rest of this lesson shows how to do the same in a bigger project, with code and a team.

## What you learn
A review loop where the agent opens and checks every screen it built before a human looks at it.

## Why it works
Human review time is the expensive part. In one delivery, this loop handled more than 300 items across 7 rounds: each fix came back with a commit, a test and a screenshot.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Write the acceptance list as numbered items</b></summary>

One line per thing that must work, one check per line, written before the build. Say what someone would see on the screen, not what the code should do.

<details>
<summary>See an example</summary>

| Too vague | Can be checked |
|---|---|
| Login works | With a wrong password, the screen shows "Wrong password" and keeps the e-mail typed |
| Form is validated | Save stays disabled while the e-mail has no @ |
| Good on phones | At 360 px wide, no text is cut and nothing scrolls sideways |

</details>

</details>

<details>
<summary><b>2. Make the agent open every screen</b></summary>

In a browser or an emulator, like a person would: it opens the screen, does what the item says, compares and takes a screenshot.

**Avoid:** accepting a check made by reading the code. The code can look right and the screen can still be broken.

</details>

<details>
<summary><b>3. Accept only two answers: pass or fail</b></summary>

Every item gets "pass" or "fail", with what the agent saw. "It should work" and "looks fine" are not answers.

<details>
<summary>See an example</summary>

```text
17  fail  Save is enabled with the e-mail empty. Expected: disabled.
18  pass  Message "Saved" appears and leaves after 3 seconds.
```

</details>

</details>

<details>
<summary><b>4. Close a fix with three proofs</b></summary>

The commit, the test that covers it and the screenshot after. If one is missing, the item stays open.

**Avoid:** checking only the item that was fixed. After a fix, the agent goes through the items of that screen again.

</details>

<details>
<summary><b>5. Review the failures, sample the passes</b></summary>

Only now does the list reach you. You read what failed, open a few of the passes at random and compare them with the screenshots.

</details>

## Set it up (2 steps)
1. Save the table below as `C:\AI\my-project\acceptance.md`, with one line for each thing that must work.
2. Paste this in your project instructions:
```markdown
Before you tell me a screen is ready, open it and check every item in C:\AI\my-project\acceptance.md. Take a screenshot and answer only pass or fail, with what you saw. A fix is done only with its commit, its test and the screenshot after. Then show me the failures first.
```
The agent needs a way to see the screen: a browser tool (for example, the Playwright MCP server) or, for a phone app, an emulator.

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
| # | Item | Result | Commit | Test | Screenshot |
|---|------|--------|--------|------|------------|
| 17 | Save button disabled while the form is invalid | pass | a1b2c3d | test_form_17 | shots/17_after.png |
```

## Is it working?
Break something on purpose, such as the text of a button, and ask for the check. The agent has to find it, say which item failed and show the screenshot.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| Everything passes on the first try | The items are vague, or it did not open the screen. Ask for the screenshot of one item, chosen by you. |
| It fixes item 17 and breaks item 9 | After each fix, it checks the whole screen again, not only the item. |
| The list never ends | Check first what a customer touches: entering, paying, saving. The rest goes to the next round. |

</details>

Rule 6 of the kit: check before and after. A tool that says "200 OK" has proven nothing ([rules](../docs/rules.md)).

---
[← 1. Files that remember](01-files-not-memory.md) · [All lessons](README.md) · [3. Reading the design →](03-ai-reads-the-design.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
