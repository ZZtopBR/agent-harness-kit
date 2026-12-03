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
