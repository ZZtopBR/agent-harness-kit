[← 4. Hands, with an order](04-hands-for-the-ai.md) · [All lessons](README.md) · [6. No inventing →](06-ai-that-does-not-invent.md) · [Português](pt/05-ai-writes-and-tests.md)

# Lesson 5: How the AI writes the code and runs the tests before it hands over

**"It should work now." You run it, and it does not.**

![A wall of test lights fills up; one stays off, gets fixed, and the counter closes at 970 of 970.](../assets/lessons/05.webp)

**[Watch the video](https://x.com/trustforgesol/status/2138063145557963037)**

## What you learn
How to make an agent prove its own code before saying "done", and how to do it from the Claude chat instead of a terminal agent.

## Why it works
AI code that looks right is cheap; AI code that passed its tests is worth something. In one product, nothing ships before 970 tests pass.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Ask for the test with the change</b></summary>

In the same request. "Tests later" never comes, and a test written afterwards tends to agree with whatever the code does.

<details>
<summary>See an example</summary>

```text
Fix the total of the invoice when there is a discount. Write the test first:
100.00 with a 10% discount must give 90.00. It has to fail now and pass after the fix.
```

</details>

</details>

<details>
<summary><b>2. Make it run the tests and paste the output</b></summary>

The agent runs them itself and pastes the last lines, as they came out. "It should pass" is not a result.

<details>
<summary>See an example</summary>

```text
$ python -m pytest -q
....................................                      [100%]
36 passed in 2.14s
```

</details>

</details>

<details>
<summary><b>3. Fix the code, never the test</b></summary>

A failing test is good news: it found the problem before your customer. The agent changes the code. If it thinks the test is wrong, it stops and asks.

**Avoid:** a deleted test, a skipped test or an expected value changed to match the wrong answer. Ask for the list of test files changed.

</details>

<details>
<summary><b>4. Test against a fake, never the real thing</b></summary>

Anything that touches the outside world, such as a post, an e-mail or a payment, is tested against a stand-in. Nothing real is sent in a test.

<details>
<summary>See an example</summary>

```python
def test_the_post_goes_out_only_once():
    sent = []                       # the fake: a list in the place of the network
    queue = Queue(publish=sent.append)
    queue.add("Hello")
    queue.run()
    queue.run()
    assert sent == ["Hello"]
```

</details>

</details>

<details>
<summary><b>5. Close with a commit, the date and the count</b></summary>

The change ends in a commit that says what was done, when, and how many tests passed. When something breaks later, you know which day it still worked.

</details>

## Set it up (2 steps)
1. Find out the command that runs your tests (in Python, usually `python -m pytest -q`). No tests yet? Ask the agent for the first one, for the part that would hurt most if it broke.
2. Paste this in your project instructions, with your command:
```markdown
Before you say it is done: 1) write or update the test for this change; 2) run python -m pytest -q and paste the last lines of the output; 3) if anything fails, fix the code, never the test, and run again; 4) commit with today's date and the number of tests that passed. In tests, nothing real is sent.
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
Before you say it is done:
1. Write or update the test for this change.
2. Run the whole test file and paste the last lines of the output.
3. If anything fails, fix the code and run again.
4. Commit with today's date and the number of tests that passed.
```

## Chat instead of terminal
Most people do this with Claude Code in a terminal. The same loop works in the Claude chat (web or desktop): project instructions carry the rules, a connected folder holds the files, and tools on your PC run the commands. The trade-off: the instructions travel with every conversation, so they cost tokens; in return every chat starts already knowing the rules. See [lesson 11](11-project-instructions.md) and [docs/claude-chat.md](../docs/claude-chat.md).

## Is it working?
Ask for a small change and wait. The answer has to arrive with the output of the tests in it, without you asking.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| It says the tests passed, with no output | Ask for the last lines, pasted. No output, not done. |
| The tests take too long | During the work, it runs only the ones of that change. The whole set runs once, before the commit. |
| Everything passes and the app is broken | The tests cover the code, not the screen. Add the check of [lesson 2](02-ai-checks-ai.md). |

</details>

---
[← 4. Hands, with an order](04-hands-for-the-ai.md) · [All lessons](README.md) · [6. No inventing →](06-ai-that-does-not-invent.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
