---
name: harness-boot
description: Start a working session from the project memory. Use when the owner says "Boot.", "resume", "where were we" or "pick up where we left off", at the start of any session on a project with a harness, and before redoing a request that may have been done already.
---

# harness-boot

You remember nothing. The files do. No access to the project folder? Ask the owner to connect it before anything else. No PROJECT_INSTRUCTIONS.md? There is no project yet: use harness-kickstart. Then read, in this order:

1. `<PROJ>\PROJECT_INSTRUCTIONS.md`, whole.
2. Pending entries: blocks marked `NOT SAVED` (pasted by the owner or listed in resume.md). Write them to their files first, with harness-record.
3. The tail of `<PROJ>\agenda.md` (last 15 to 20 KB).
4. `<PROJ>\resume.md`. Items marked "assumed" are not facts: check them before relying on them.
5. The last block of the active plan.
6. Today's work: files changed today in the project, not only the agenda. A session may have worked without logging.
7. Gaps: `<placeholders>` left in Part 2 and in the files. Fill from the files and the work what you can.

Then reply in three lines at most: where things stand, what is pending, what you will do first.

## Before each task
Read what the trigger table in PROJECT_INSTRUCTIONS.md points to: `shared\processes.md` for a numbered task, `shared\troubleshooting.md` for any error, `decisions.md` for any rule, `shared\index.md` for any path. Never guess a path.

## Wrong / right (real cases)
Wrong: the owner asked to transcribe ten videos. The agent read the agenda tail, saw nothing, and did it all again. An earlier session had done it and not logged it.
Right: before executing, search the files changed today and the request's own code or id. Found it? Audit and complete; do not redo.

Wrong: interview rules were already in the project file, but the task started without reading it, and the same mistakes came back. The owner: "I thought it was already in the file."
Right: the trigger table sends "interview" to that file before the first answer.

## Never
- Search old chats before reading the files.
- Start the task before the boot reply.
