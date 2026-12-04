---
name: harness-record
description: Write what happens into the project memory as it happens: the owner's words verbatim, numbered decisions, procedures, files. Use while working on a project with a harness, when the owner sets a rule ("from now on", "always", "never"), says "note this" or "log it", and when a file is created, moved or retired.
---

# harness-record

Write as you go, not at the end. Each fact has one home; other files cite it by number or marker.

| What | Where |
|---|---|
| Progress; the owner's words verbatim, with the time | `<PROJ>\agenda.md` |
| A rule the owner sets | `<PROJ>\decisions.md` first: next free number, the quote. Others cite the number |
| A new step-by-step | `<SHARED>\processes.md`, by number |
| A file born, moved or retired | `<SHARED>\index.md`, this project's section, full path |
| Something worth a CV line | propose it; `<SHARED>\accomplishments.md` only with the owner's OK |
| An error | harness-error |

## Provoke decisions
Decisions let a long task run without the owner stepping in: the rules already answer the questions. They are born in conversation and die there if nobody writes them. Do not wait for "note this":
- The owner says "always", "never", "from now on": record it directly.
- The owner chooses between options, corrects you, approves with a condition, or says how something must be: ask once, in the reply, "Should this hold from now on, or only today?" From now on → decisions.md with the owner's words. Only today → agenda.
- Before a long task, list the questions it will raise (format, limits, who approves, what to do when a step fails). Each one with no answer in decisions.md: ask it before starting. The answer is a decision.
- At closing, list the session's candidates (choices and corrections not yet recorded) and ask once.
- One question per reply. A candidate without the owner's yes is not recorded.

Example: the owner corrects a report, "send these as PDF, never as Word." Wrong: the agenda gets it, decisions.md does not, and the next session sends Word again. Right: "Should this hold from now on?" Yes: recorded with the quote; the next session reads it at boot.

## The tool's own memory does not replace this
Some tools keep their own memory (Claude Code's auto memory, per folder). It does not reach other projects or other tools, and the owner cannot review it with the project. Write the rule, error or quote in the harness file first; a line in the tool's memory may point to it.

## How to write
- Time from the clock, never from memory.
- Quote the owner exactly. Your reading goes apart, marked "my reading:" or "to confirm:".
- Edit by a unique anchor (`<!-- MARK_... -->`) or append at the end. Back up first. Never rewrite a whole file.
- Shared files: re-read the stretch right before writing; another project may have written.
- Read back after writing and compare. "Saved" without a read-back is a claim, not a check.

## The memory lives on disk
- No access to the folder: ask the owner to connect it. Do not work around it.
- Until it is connected: give each entry in a fenced block marked `NOT SAVED` and list it in resume.md. The next session with disk writes them first.
- A temp folder or a cloud sandbox disk is not a home: it dies with the session. Never say "logged" for those.

## Wrong / right (real cases)
Wrong: the owner wrote "we need a mirror". The agent logged "find similar tools" and spent the turn on it. He meant how the top profiles present their products.
Right: log his words exactly; apart, "my reading: similar tools — to confirm".

Wrong: the agent wrote 17:45 in the log at 17:40, from memory.
Right: read the clock, then write.

## Never
- Invent a fact, number, date or quote.
- Copy a decision into several files: cite its number.
- Write a secret anywhere.
