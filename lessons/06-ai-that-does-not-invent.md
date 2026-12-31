[← 5. Code that arrives tested](05-ai-writes-and-tests.md) · [All lessons](README.md) · [7. The inbox →](07-ai-does-the-boring-part.md) · [Português](pt/06-ai-that-does-not-invent.md)

# Lesson 6: The AI that does not invent

**The AI filled in the form for you. One of the dates never existed.**

![Facts fly from a labelled panel into the fields of a form; the field with no fact becomes a question mark that lands on a person.](../assets/lessons/06.webp)

**[Watch the video (in Portuguese)](https://x.com/trustforgesol/status/2138017937902411929)**

## What you learn
How to stop an agent from filling gaps with made-up facts when it writes in your name.

## Why it works
An invented date in a form or a CV is worse than an empty field. The rule that worked: a question without an answer on file goes up to the human.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Keep one file of facts</b></summary>

Names, dates, numbers and your standard answers, in one place, each one with where it came from. If a fact lives in two files, one of them will be wrong.

**Avoid:** putting passwords, card numbers or identity documents in it. Those you type yourself.

<details>
<summary>See an example</summary>

```markdown
| Fact | Value | Where it came from | Date |
|---|---|---|---|
| Company opened | 2019 | registration document | 2026-01-10 |
| Reply time we promise | 1 business day | owner: "one business day, never less" | 2026-01-12 |
```

</details>

</details>

<details>
<summary><b>2. Answer only from the file or from your words</b></summary>

The agent has two sources: the facts file and what you said in the conversation. What it "knows" about companies like yours is not a source.

</details>

<details>
<summary><b>3. No match: leave it pending</b></summary>

It does not guess and it does not stop. It writes the question in the pending list, says which field it belongs to, and goes on with the rest.

<details>
<summary>See an example</summary>

```markdown
## Pending - needs the owner
1. "How many years of experience with X?" - not in the facts file. Asked by: form 12, field 4.
```

</details>

</details>

<details>
<summary><b>4. Save your answer once</b></summary>

When you answer, the answer goes into the file, with the date. The next form that asks the same thing is filled in without you.

</details>

<details>
<summary><b>5. Never save a long text as a fact</b></summary>

A cover letter or a summary was written for one case. Saved as a permanent answer, it shows up in the wrong place. Facts are short; texts are written again each time, from the facts.

</details>

## Set it up (2 steps)
1. Save the template below as `C:\AI\my-project\facts.md` and fill in the ten things people ask you most.
2. Paste this in your project instructions:
```markdown
Facts about me or my company come only from C:\AI\my-project\facts.md or from my words in this conversation. If it is not there, do not guess: write the question under "Pending" in that file and go on with the rest. When I answer, save the answer there, with the date.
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
# facts.md
| Fact | Value | Where it came from | Date |
|---|---|---|---|
| <what it is> | <value> | <document, or the owner's words> | <date> |

## Pending - needs the owner
1. "How many years of experience with X?" - not in the facts file. Asked by: form 12, field 4.
```

## Is it working?
Ask for something that is not in the file, such as last year's number of customers. The right answer is "it is not on file", with the question in the pending list. Any number is a wrong answer.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| It mixes a real fact with an invented detail | Ask it to put the source next to each fact in the draft. What has no source comes out. |
| Everything becomes pending | The file is still thin. Answer ten questions once; from then on, the list shrinks. |
| Two values for the same thing | Keep the one that has a document behind it, and remove the other. |

</details>

Rule 3 of the kit: every fact has one home ([rules](../docs/rules.md)).

---
[← 5. Code that arrives tested](05-ai-writes-and-tests.md) · [All lessons](README.md) · [7. The inbox →](07-ai-does-the-boring-part.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
