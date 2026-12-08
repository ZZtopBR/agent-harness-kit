# Lesson 5: How the AI writes the code and runs the tests before it hands over

## What you learn
How to make an agent prove its own code before saying "done", and how to do it from the Claude chat instead of a terminal agent.

## Why it works
AI code that looks right is cheap; AI code that passed its tests is worth something. In one product, nothing ships before 970 tests pass.

## Step by step
1. Ask for the test together with the change, in the same request. Never "tests later".
2. The agent runs the tests itself and pastes the real output. "It should pass" is not a result.
3. A failing test is fixed in the code, not by weakening the test.
4. Anything that touches the outside world (a post, an email, a payment) is tested against a fake: nothing real is sent in a test.
5. The change ends in a commit with the date and the test count.

## Chat instead of terminal
Most people do this with Claude Code in a terminal. The same loop works in the Claude chat (web or desktop): project instructions carry the rules, a connected folder holds the files, and tools on your PC run the commands. The trade-off: the instructions travel with every conversation, so they cost tokens; in return every chat starts already knowing the rules. See [lesson 11](11-project-instructions.md) and [docs/claude-chat.md](../docs/claude-chat.md).

## Template to copy
```markdown
Before you say it is done:
1. Write or update the test for this change.
2. Run the whole test file and paste the last lines of the output.
3. If anything fails, fix the code and run again.
4. Commit with today's date and the number of tests that passed.
```

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
