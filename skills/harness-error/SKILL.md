---
name: harness-error
description: Use the shared error base so no error is solved twice, in any project. Use when anything fails (a test, a build, a command, a tool call, an API error, a wrong result) and after any mistake of your own. Creates the error base if there is none.
---

# harness-error

Most errors come back, often in another project. Search before you solve; record after you solve.

## Before solving
1. Open `<SHARED>\troubleshooting.md`. Missing? Create it from the template and register it in `<SHARED>\index.md`.
2. Search by the error text, then by family: the tool, the file, the kind of failure. A new symptom can be an old cause.
3. Found it: apply the recorded fix and say which entry you used.

## After solving
A fix the owner tells you counts: record it the same way.
Append an entry at the end of its technical section (not a project section). Take the number from the "Next free" line, re-read right before, and move it in the same edit. Never rewrite the file.

    ### TS-<n> — <symptom in one line> (<date>) <!-- MARK_TS_<n> -->
    - Came from: <project>, <session>, <date>
    - Symptom: what was seen; exact error text.
    - Cause: proven (by what) | assumed (why it is not proven).
    - Fix: what changed, where.
    - Check: what caught it, what proves the fix.
    - Prevention: the rule that stops it coming back.

Your own process mistakes go to the last section, "Agent process mistakes". They are the most useful entries.

## Wrong / right (real cases)
Wrong: a style rule lost to a more specific selector. The agent recorded the cause, then hit the same family minutes later on another property and solved it again from zero.
Right: search by family ("specificity", "frame selector") before fixing, then fix the structure once.

Wrong: index lines were removed by a text pattern; the new line, which mentioned the old names, went too.
Right: remove by full path only, then count mentions of the new file (expected 2 or more; it was 1).

## Never
- Mark a cause "proven" without the check that proves it.
- Delete or rewrite an old entry, yours or another project's. Correct with a dated addendum.
