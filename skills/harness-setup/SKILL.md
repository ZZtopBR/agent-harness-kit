---
name: harness-setup
description: Set up the file-based project memory (shared index, error base, processes and tools; per-project instructions, agenda, decisions and resume) for a project that has none. Use when the owner says "set up the harness" or "create the project memory", or when harness-boot finds no harness.
---

# harness-setup

Give this project a memory that outlives your session, on disk, in two levels. Understand the project first; write second. Keep it small: the owner fills it over time.

## Where the kit is
Installed as a Claude Code plugin: `${CLAUDE_PLUGIN_ROOT}/`. Otherwise: the folder where the owner put this repository. Below, `<KIT>` is that folder.

## Steps
1. Find ROOT (the folder that holds the owner's projects). No access to it? Ask the owner to connect it; do not work around it.
2. `<ROOT>\shared\` exists? Reuse it. If not, create it and `shared\backups\`, and copy `<KIT>/templates/shared/` in, plus `<KIT>/AGENTS.md` (agents without skills read it there).
3. Create `<ROOT>\<project>\` and `<project>\backups\`; copy `<KIT>/templates/project/` in. Check that both backups folders exist before going on.
4. Never overwrite a file that exists: an existing file is history.
5. Understand the project (next section) before writing Part 2.
6. Tell the owner the cost and the gain, in one line, before writing the instructions: "These instructions load at the start of every session: about <N> tokens. In exchange I stop searching the disk for files and past errors, and stop guessing what you already decided." N = characters of the file ÷ 4; measure it, do not guess.
7. Write PROJECT_INSTRUCTIONS.md:
   - **Part 1 (the system):** copy it, do not write it. Another project under ROOT already has PROJECT_INSTRUCTIONS.md? Copy its Part 1 exactly: it carries the owner's adjustments. No other project? Copy Part 1 from the template and fill the owner-wide blanks once (language, tools).
   - **Part 2 (this project):** write it from what you understood. Show it in the chat, then save it. Unknown stays a `<placeholder>`.
8. Rules the owner stated in the interview go to decisions.md, each with the owner's words verbatim (harness-record, "Provoke decisions").
9. First agenda entry: date and time from the clock, "harness created", the owner's request word for word.
10. In the project's code folder (the folder the agent is opened in), add the pointer block from `<KIT>/templates/project/POINTER.md`, filled with the full paths: at the end of `CLAUDE.md` (Claude Code loads it in every session) and of `AGENTS.md` (Copilot, Cursor, Codex). Create the file if it does not exist; never rewrite an existing one. Without this block a new session never learns the harness exists.
11. Add a section for this project to `shared\index.md` and register every file you created, full path.
12. Tell the owner the word that starts every session: "Boot."

## Understand the project first
Read before you ask: README, docs, the code folder, the request. Then ask the owner only what you could not find, one question per reply, the most important first:
1. What is the project for, and what does "done" or "good" look like?
2. Who decides? Who else is involved: people, companies, clients?
3. Where does everything live: code, documents, data? Full paths.
4. What must never happen here? Data that never leaves, screens not to touch, things sent only with an order.
5. What have you already decided that I must follow? Each answer is a decision.
6. Which tasks repeat? Each one becomes a process.
7. Which tools do you use, and which are forbidden? (Only for the first project: later ones copy it with Part 1.)
Then show what you understood in five lines at most. The owner corrects; you write.

## Wrong / right (real case)
Wrong: an edit began with "back up first"; the copy failed because the backups folder did not exist, and the edit went ahead without a copy.
Right: setup creates both backups folders and checks them. An edit whose backup fails stops.

## Never
- Overwrite an existing file, or another project's section in `shared\`.
- Rewrite Part 1 for one project. A change to Part 1 is made with the owner, in every project.
- Put a password, token or key in any harness file.
- Invent purpose, rules or people. Unknown stays a `<placeholder>` for the owner.
