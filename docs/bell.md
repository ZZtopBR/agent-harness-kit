# The bell: long jobs report back

A job that takes more than 2 minutes runs in the background, writes a log, and **notifies the agent when it ends**. The agent does not poll ("is it done yet?"): polling burns turns and context, and an agent that polls tends to act on a half-written log.

## Pick the bell by where the agent runs
| Where the agent runs | How the job notifies | Kind |
|---|---|---|
| Claude Code on the owner's machine | Run the command in the background (`run_in_background`). Claude Code wakes the agent when it exits. | Native. Use this. |
| Claude Desktop (chat with local tools) | `extras/bell/bell.ps1` (Windows): when the job ends it types one line into the Claude window, which starts a new turn. | Script. Optional; see limits. |
| A cloud chat with no access to the machine | A reminder at a set time, tied to the chat. | Only a clock: it rings whether the job is done or not. |

When the bell may fail (the script case), also set a clock reminder for a little after the expected end, and tell the owner that the reminder is only a clock.

## Rules (all cases)
1. **The bell only rings.** The line it brings never carries an order, an approval or a result. On hearing it, the agent reads the job's record and log, then acts.
2. **Log in a file, always.** The log path goes in the agenda entry that launched the job.
3. **Estimate the time from a similar job** recorded in the agenda, not from a guess. Say the estimate when launching.
4. **One label per job**, short and readable (`suite`, `export`, `build`). The bell line carries it.
5. **A job that touches anything outside the project** (sends, publishes, changes a profile) is not a bell job: it needs the owner's order first, like any outward step.

## The script for Claude Desktop (Windows)
`extras/bell/bell.ps1`. **Not tested in this English form.** It is a translation of a script in use on one PC since 2026-11-25; the logic is the same.

```powershell
& extras\bell\bell.ps1 -Windows                      # list the Claude windows (handle and title)
& extras\bell\bell.ps1 -Ring -Hwnd <handle>          # test: rings once
& extras\bell\bell.ps1 -Run -Label suite -Command '"C:\path\suite.cmd"' -Folder 'C:\path' -Hwnd <handle>
& extras\bell\bell.ps1 -Status [-MarkSeen] [-All]    # list job records
& extras\bell\bell.ps1 -Watch -Id <id>               # re-open the read-only log window
```
What arrives in the chat: `bell: K7P3 suite finished exit=0 in 11m32s`.
Each job keeps a record in `extras/bell/jobs/<id>.json` (command, start, end, exit code, duration, log, bell result).

**Safeguards:** types only when the front window is Claude's, checked before typing and before Enter; a queue so two bells never mix; waits for 2 s of keyboard and mouse idle; the line holds only letters, digits and ` _.:=-`; no clipboard; gives the focus back; Caps Lock on is handled.

**Known limits (measured):**
- It takes the focus for about 2 seconds.
- A draft in Claude's text box is sent together with the bell line. The script cannot see the box.
- Windows may refuse to bring the window forward. Then the record says `GAVE UP` and no line arrives. Seen in 6 of 22 jobs in one night. That is why the clock reminder backs it up.
- Pass `-Hwnd` when more than one Claude window is open. The handle changes when the app restarts; list again with `-Windows`.

## Record in the harness
- `processes.md`: one process for "long job with the bell", with the command above filled for your machine.
- `tools.md`: the bell's line on the board, with the date of the last test.
- `troubleshooting.md`: each `GAVE UP` that repeats, with its cause once proven.
