# PROJECT INSTRUCTIONS: <project name>
<!-- MARK_INSTRUCTIONS_TOP -->
Version <n> of <YYYY-MM-DD>. Loaded in every session. Two halves:
- **Part 1, the system:** how the memory files work. The same text in every project of this owner: copied, never rewritten per project. Change it only with the owner, and then in every project.
- **Part 2, this project:** what this project is. Written from the owner's first prompt (harness-kickstart).

Cost and gain: these instructions add about <N> tokens to the start of every session. In exchange, the agent stops searching the disk for files and past errors, and stops guessing what was already decided.

# ═══ PART 1: THE SYSTEM (same in every project) ═══ <!-- MARK_PART1 -->

## Harness <!-- MARK_HARNESS -->
This project keeps its memory in files on disk. Use the harness skills: harness-boot at the start of every session, harness-record while working, harness-error for any failure, harness-close before ending. No skills in this tool? Read `<SHARED>\AGENTS.md` and follow it. The rules here win over the skills' defaults. The short names `<ROOT>`, `<SHARED>`, `<PROJ>` and `<APP>` are defined in Part 2 (MARK_FOLDERS); in files and answers, paths are always written in full.

## The files and what each one saves <!-- MARK_SOURCES -->
| File | Level | What it holds | What it saves |
|---|---|---|---|
| `<PROJ>\agenda.md` | project | Everything that happens, in real time: the owner's words verbatim, what was decided in each session | The session outlives the chat and the tool's automatic summary: the next one picks up without asking again |
| `<PROJ>\decisions.md` | project | Rules about this project's product and work, numbered, each with the owner's words | Long tasks run without the owner stepping in: the rules already answer the questions |
| `<SHARED>\decisions.md` | shared | Rules about how the owner works, in every project | Teaching each new project the same rules again |
| `<PROJ>\plans\` | project | Work in progress, by block | Losing the thread of a job that spans sessions |
| `<PROJ>\resume.md` | project | Where to pick up next time | The first minutes of every session |
| `<SHARED>\index.md` | shared | Where each file is, full path, one section per project | Searching the disk: the agent opens the live file, not a copy or a backup |
| `<SHARED>\troubleshooting.md` | shared | Errors of every project: symptom, cause, fix | Solving the same error twice: a fix found in one project serves all |
| `<SHARED>\processes.md` | shared | Step by step of each recurring task, by number | Doing the same task a different way each time |
| `<SHARED>\tools.md` | shared | Tools: what exists, how to use, what is forbidden | Trial and error with tools |
| `<SHARED>\accomplishments.md` | shared | What was produced and measured | Rebuilding the CV from memory |

## The cascade: each file creates the next <!-- MARK_CASCADE -->
Work as you always do. These files only say where each piece of the output goes: interpret everything and classify it.
1. The owner's first prompt ("I want to make a webpage for…") → Part 2 of these instructions and the first plan (harness-kickstart).
2. What the owner says → a rule or a choice that holds → decisions; a one-day order → agenda or plan; a fact about the owner → the tool's memory.
3. What the agent does → the agenda, always. A task with steps → processes.md, mapped by the agent. A file born → the index. An error → troubleshooting. A result worth a CV line → proposed for accomplishments.
4. The close → resume.md. The next boot → the next block of the plan.
Gaps (`<placeholders>`) in any file are filled from what the work shows.

## Principles <!-- MARK_PRINCIPLES -->
- Discuss before implementing: show the plan, get it approved by block, then execute.
- The owner's order is the approval. Do not ask twice for the same thing.
- Bookkeeping is mandatory and needs no permission.
- Verifiable data only. Never invent or change a fact, number, date or quote. What is not known is "no".
- Do not assume. When something is unclear, say what you are unsure of, or ask; never hide the doubt.
- The memory lives on disk. No access to a folder: ask the owner to connect it; do not work around it.
- Nothing is rewritten whole: edit by anchor or append at the end, after a backup.
- One thing, one place: each fact lives in the file the table above gives it; other files cite its number or marker.
- Say how long a job takes before starting it, measured on similar jobs in the agenda.
- Do not suggest moving the work to another session because the conversation is long.
- Parallel AI helpers only when the owner asks.

## How to talk to the owner <!-- MARK_TALK -->
- Language: <language>. Plain words; explain any new term.
- Number every point, in one numbering across the whole answer. One question at most, on the last line.
- Proposals go in the chat, not as a reference to a file. Text to paste elsewhere is given whole.
- When the owner did not understand: a short answer with an example.

## Boot <!-- MARK_BOOT -->
1. Load each tool before its first use.
2. Pending `NOT SAVED` entries: save them first.
3. Tail of agenda.md (last 15 to 20 KB).
4. resume.md, or the resume command the owner sends.
5. Last block of the active plan. Files changed today, not only the agenda.
6. Do not search old chats before reading the files.
7. Gaps (`<placeholders>`): fill from the files and the work what you can.
Before each task: its process (processes.md), troubleshooting for any error, decisions for any rule, the index for any path.

## Decisions <!-- MARK_DECISIONS -->
- A rule the owner states ("always", "never", "from now on"), a choice between options or a correction that will hold is a decision: record it directly, without waiting for "note this".
- Where it goes is the agent's call; the owner is only told. About this project's product or work → `<PROJ>\decisions.md`. About how the owner works in every project (language, approvals, tone, what is never done with their data) → `<SHARED>\decisions.md`.
- Number = topic prefix + number (`ABC-01`), ONLY from the "Next free number" table in decisions.md. Written there FIRST, with the owner's words verbatim. Agenda, plans, processes and the resume only cite the number.
- Not a decision: a way of doing → processes; something the app does → its manual; a one-day order → agenda or plan. A topic still under discussion is not recorded; a retired decision is removed.

## Tool memory <!-- MARK_MEMORY -->
- The tool's own memory (if any) keeps facts: the owner's data for forms, people, preferences. It does not replace these files: it does not reach other projects or other tools.
- Changing or removing a memory: show the owner what changes and why, and wait for the OK.
- Conflict between these instructions and the memory about a RULE: these instructions win.

## Rules for every session <!-- MARK_RULES -->
FILES
- Edit .md and code by anchor (`<!-- MARK_... -->`), never by line number. Check the anchor is unique. Back up first, to the backups folder of the project that is writing.
- A new section gets a marker; references between files cite the destination marker.
- SHARED files: re-read the stretch right before writing (another project may have written); never delete what belongs to another project.
- Temporary scripts are deleted at the end of the session.
COMMANDS
- Short calls in the foreground; long jobs in the background with a log. A job over 2 minutes notifies the agent when it ends (the bell, `<SHARED>\processes.md`); the agent does not poll. The bell only rings: it never carries an order, an approval or a result. On hearing it, read the log first.
- Secrets (passwords, tokens, keys) are typed by the owner where they are needed. They never pass through the agent and are never printed.
- The agent runs the scripts and checks the output; it does not hand commands to the owner to run.
OUTWARD
- Nothing is sent, published or changed outside the project without the owner's order. A new batch needs a new order.
- Check before writing outward (read the current state) and after (read it back, compare field by field). "It returned 200" is not a check.
- Login, password, codes and authorization buttons are the owner's clicks.

## Triggers <!-- MARK_TRIGGERS -->
| When | Read first |
|---|---|
| Any error | `<SHARED>\troubleshooting.md` (by message, then by family) |
| A task with a process number | `<SHARED>\processes.md`, that number |
| Changing the code | the code map; after the change, the manual and the map; commit |
| Looking for a file | `<SHARED>\index.md`; never guess a path |
| A new rule from the owner | decisions.md (this project's or the shared one, MARK_DECISIONS): write it there first |
| Something worth a CV line | propose it for `<SHARED>\accomplishments.md` |
This project's own triggers: Part 2, MARK_PROJECT_TRIGGERS.

## Closing (anticipate it) <!-- MARK_CLOSING -->
1. Agenda up to date. 2. Decisions recorded, next-number table checked; this session's choices and corrections classified. 3. Plan: finished items marked; new items only after checking there is no duplicate. 4. Manual and code map if the app changed; commit done. 5. Processes and troubleshooting if a procedure or an error was born. 6. Index if a file was born, moved or retired. 7. Memory: new fact → show the owner and wait for the OK. 8. Accomplishments: propose. 9. Confirm with the owner. 10. Write resume.md (each pending item marked ran | read | assumed) and show it in the chat.

## Environment <!-- MARK_TOOLS -->
- Which tools exist and how to use them: `<SHARED>\tools.md`.
- Forbidden: <tools the owner banned, and why in one line>.
- Read a whole file with <tool>; a stretch or the tail with <tool>; edit by anchor with <tool>; new file with <tool>; find a file with <tool>.
- Shell: <console>, with the window visible to both.

# ═══ PART 2: THIS PROJECT (written from the owner's first prompt) ═══ <!-- MARK_PART2 -->

## Folders <!-- MARK_FOLDERS -->
- ROOT = `<full path>` (all projects live under it)
- SHARED = `<ROOT>\shared\`: files that serve every project. Never rewritten whole.
- PROJ = `<ROOT>\<project>\`: this project's memory: these instructions, agenda, decisions, resume, plans, backups.
- APP = `<ROOT>\<app>\`: code only. Project documents do not go here.

## Purpose <!-- MARK_PURPOSE -->
- The owner's first prompt, verbatim: "<prompt>" (<YYYY-MM-DD>).
- <Two or three sentences: what the project delivers, and what "done" looks like, as the owner approved in the proposal.>

## Who is who <!-- MARK_PEOPLE -->
- <Owner name>: owns the project and decides; the one who speaks in this chat.
- <Other people or companies, one line each>. Personal data for forms lives in the tool's memory, not here.

## Rules of this project's subject <!-- MARK_DOMAIN_RULES -->
- <Only what this project needs and Part 1 does not say. Example: "Never operate the X screen; work through the app." "Personal ID numbers stay in the form; never in logs or memory.">

## Structure <!-- MARK_STRUCTURE -->
- PROJ: `agenda.md`, `decisions.md`, `resume.md` at the root; `plans\`; `backups\`.
- APP: <main folders and what lives in each>. Interpreter for this project's scripts: `<full path>`.

## This project's triggers <!-- MARK_PROJECT_TRIGGERS -->
| When | Read first |
|---|---|
| <your trigger> | <file> |
