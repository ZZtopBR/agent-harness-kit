# Lesson 12: The same mistake, never twice

## What you learn
How to make the agent record every error itself, read that record before it fixes anything, and turn each fix into a step of the process, so the error stops coming back.

## Why it works
Most errors come back, often in another project. One shared file means a fix found once is found again, instead of solved from zero. Ours holds over 400 entries from three projects.

## Step by step
1. One shared file, `troubleshooting.md`, for all projects. Sections by technology or process, never by project.
2. Before solving anything, the agent searches it: by the error text, then by family (the tool, the file, the kind of failure). A new symptom can be an old cause.
3. After solving, the agent writes the entry itself: symptom, cause (proven or assumed), fix, check, the process where it happened and a rule that stops it from coming back.
4. The rule becomes a step. The agent adds the prevention to the process where the error happened, with the entry number next to it. A record you search saves time; a step stops the error before it happens.
5. Its own process mistakes (said without checking, did not read first) go to the last section. They are the most useful entries.
6. The order lives in the project instructions, read in every session. The format lives in the file. You never have to ask.

## Set it up (2 steps)
1. Create one folder for all your projects, `C:\AI\`, and save two files in it: [troubleshooting.md](../templates/shared/troubleshooting.md) and [processes.md](../templates/shared/processes.md). The line of step 2 comes at the top of the first one, ready to copy.
2. Paste this line in your project instructions:
```markdown
Any error: search C:\AI\troubleshooting.md first. After the fix, write the entry yourself: symptom, cause, fix, check, process, prevention. Then add the prevention as a step in that process, in C:\AI\processes.md. Do not ask.
```
Always the full path: an agent that has to look for the file may not find it. Saved them in another folder? Write that path, in both places (on a Mac: `/Users/you/AI/troubleshooting.md`).

Where the project instructions live:

| Tool | Where to paste the line |
|---|---|
| Claude Projects (chat) | the project's Instructions |
| Claude Code | `CLAUDE.md` at the root of the project |
| Other coding agents | `AGENTS.md` at the root of the project |

The agent must be able to read and write both files. Claude Code can. In the Claude chat, connect a file tool (an MCP server with access to that folder).

## Entry template
```markdown
### TS-14 — Upload fails with "413 too large" (2026-01-20) <!-- MARK_TS_14 -->
- Came from: website, session 12, 2026-01-20
- Process: publishing a video, step 3
- Symptom: the upload stops with "413 too large".
- Cause: proven (the server limit is 10 MB; the file had 18 MB).
- Fix: export a lighter copy before uploading.
- Check: the same file went up after the change.
- Prevention: check the file size before any upload.
```

## Make it part of the process
The prevention does not stay only in the entry. The agent adds it to the process it belongs to, in `C:\AI\processes.md`:
```markdown
## PROCESS 7: publishing a video
1. Record
2. Export
3. Check the file size, 10 MB at most (TS-14)
4. Upload
```
Next time, the agent follows the process and the check runs before the upload. If someone asks why the step is there, TS-14 has the answer.

Template files: [`templates/shared/troubleshooting.md`](../templates/shared/troubleshooting.md) and [`templates/shared/processes.md`](../templates/shared/processes.md). Skill: [`skills/harness-error`](../skills/harness-error/SKILL.md). Rule 9 of the kit: errors are an asset ([rules](../docs/rules.md)).

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_