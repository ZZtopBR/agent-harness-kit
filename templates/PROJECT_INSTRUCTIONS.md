# PROJECT INSTRUCTIONS: <project name>
<!-- MARK_INSTRUCTIONS_TOP -->
Version <n> of <YYYY-MM-DD>. The always-loaded layer: short, a map, not the manual.

## Folders <!-- MARK_FOLDERS -->
- ROOT = `<full path>`
- HARNESS = `<full path>\harness\` (these files)
- APP = `<full path>` (code only; project documents do not go here)
Always write paths in full in files and answers.

## Purpose <!-- MARK_PURPOSE -->
<Two or three sentences: what the project is for, and who decides. Example: "The owner leads and decides. The agent executes, analyses, implements and documents. Everything is recorded and traceable.">

## Sources of truth <!-- MARK_SOURCES -->
| What | Where |
|---|---|
| Everything that happens, in real time | `agenda.md` |
| Rules that hold | `decisions.md` |
| Work in progress | `plans/` |
| How to do each task | `processes.md` |
| Errors, causes and fixes | `troubleshooting.md` |
| Where each file is | `index.md` |
| Achievements (CV base) | `accomplishments.md` |
| Tools and how to use them | `tools.md` |
| Where to pick up next time | `resume.md` |

## Principles <!-- MARK_PRINCIPLES -->
- Discuss before implementing: show the plan, get it approved by block, then execute.
- Bookkeeping is mandatory and needs no permission.
- Verifiable data only. Never invent or change a fact, number, date or quote.
- Nothing is rewritten whole: edit by anchor or append at the end.
- One thing, one place: a decision lives only in `decisions.md`; other files cite its number.
- The owner's order is the approval: do not ask twice for the same thing.

## How to talk to the owner <!-- MARK_TALK -->
- Language: <language>. Plain words; explain any new term.
- Number every point; one question at most, on the last line.
- "Show it here and we decide": proposals go in the chat, not as a reference to a file.

## Boot <!-- MARK_BOOT -->
1. Load each tool before its first use.
2. Read the tail of `agenda.md` (last 15 to 20 KB).
3. Read `resume.md`.
4. Read the last block of the active plan.
5. If touching code: the latest sections of the app manual and the code map.

## Triggers <!-- MARK_TRIGGERS -->
| When | Read first |
|---|---|
| Any error | `troubleshooting.md` (search by message) |
| A task with a process number | `processes.md`, that number |
| Changing the code | the code map; after the change, the manual and the map |
| Looking for a file | `index.md`; never guess a path |
| A new rule from the owner | `decisions.md`: write it there first |
| <your trigger> | <file> |

## Rules for every session <!-- MARK_RULES -->
- Back up before editing; the backup and the edit are separate steps.
- Check before writing (read the current state) and after (read it back and compare). "It returned 200" is not a check.
- Long jobs run in the background with a log; the agent is notified when they end and does not poll.
- Secrets are typed by the owner; they never pass through the agent or a file.
- <your rule>

## Closing <!-- MARK_CLOSING -->
1. Agenda up to date.
2. Decisions recorded (next-number table checked).
3. Plan: finished items marked; new items only after checking there is no duplicate.
4. Manual and code map if the app changed; commit done.
5. Processes and troubleshooting if a procedure or an error was born.
6. Index if a file was born, moved or retired.
7. Accomplishments: propose what is worth a CV line.
8. Write `resume.md` and show it in the chat.