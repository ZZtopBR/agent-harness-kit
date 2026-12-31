---
name: harness-kickstart
description: 'Use FIRST when asked to make a page, site, store or app ("quero uma página para o meu pet shop"): propose the project, wait for the OK, then guide it step by step to the end. Also on "kickstart".'
---

# harness-kickstart

Everything starts with the owner's prompt. The structure and the files come with the kit: never ask the owner about them. Work as you always do; the kit only says where each piece of the output goes.

## Where the kit is
Installed as a Claude Code plugin: `${CLAUDE_PLUGIN_ROOT}/`. Uploaded to Claude chat: this skill's own folder, which carries `templates/` and `AGENTS.md` beside this file. Otherwise: the folder where the owner put this repository. Below, `<KIT>` is that folder.

## 1. From the prompt to a proposal
- Read the prompt. Clear enough to tell what is being built? Propose now. If not, clarify what you need the way you always would; do not assume.
- A text, an answer, a quick fix: no project, just do it. Something people will use (a page, a store, an app, a course) is a project, even when you could build a first version in one go: building it at once skips what the owner never got to say.
- The proposal, in the chat, short: the project's name; what it delivers and what "done" looks like; the first plan in blocks (what each block delivers); where it will live; and the cost line: "These instructions load at the start of every session: about <N> tokens. In exchange I stop searching for files and past errors, and stop guessing what you already decided." N = characters of the instructions ÷ 4; measure, do not guess.
- Say where it starts: the first block, and what you need from the owner for it, if anything.
- The owner approves or corrects. Nothing is created before the OK: no file, no page, no artifact.

## 2. The instructions
- **Part 1 (the system):** copied, never written. From another project's PROJECT_INSTRUCTIONS.md under ROOT when one exists (it carries the owner's adjustments); otherwise from `<KIT>/templates/project/PROJECT_INSTRUCTIONS.md`, with the owner-wide blanks (language, tools) filled once from what you can see.
- **Part 2 (this project):** written from the prompt and the proposal. The prompt goes in verbatim. What you do not know stays a `<placeholder>`: a gap you fill from the work, not a question.
- Tell the owner how it works where they are:
  - Claude Code, or Claude Desktop with a folder: the files go on disk (step 3); the pointer block makes every new session find them.
  - Claude chat: the instructions go in the project's instructions field. With a connected folder (Claude Desktop), the files go on disk. Without one, the chat's sandbox does not keep files: create them and hand them over as downloads; the owner keeps them in a folder and adds them to the project's knowledge. At each close, hand over the files that changed (harness-close). Say this plainly; never call a sandbox file "saved".
  - Copilot, Cursor, Codex: the files on disk, and the pointer in `AGENTS.md`.

## 3. Create the files (after the OK)
1. Find ROOT (the folder that holds the owner's projects). No access to it? Ask the owner to connect it; do not work around it.
2. `<ROOT>\shared\` exists? Reuse it. If not, create it and `shared\backups\`, and copy `<KIT>/templates/shared/` in, plus `<KIT>/AGENTS.md` (agents without skills read it there).
3. Create `<ROOT>\<project>\` and `<project>\backups\`; copy `<KIT>/templates/project/` in. Check that both backups folders exist before going on. Never overwrite a file that exists: an existing file is history.
4. PROJECT_INSTRUCTIONS.md: Part 1 copied, Part 2 written.
5. The first plan in `<PROJ>\plans\`: one block per delivery (`plans\README.md`).
6. What the owner already said that holds goes to decisions; harness-record says which file.
7. First agenda entry: date and time from the clock, "project created", the owner's prompt word for word.
8. In the project's code folder (the folder the agent is opened in), add the pointer block from `<KIT>/templates/project/POINTER.md`, filled with the full paths: at the end of `CLAUDE.md` (Claude Code loads it in every session) and of `AGENTS.md` (Copilot, Cursor, Codex). Create the file if it does not exist; never rewrite an existing one.
9. Add a section for this project to `shared\index.md` and register every file you created, full path.
10. Tell the owner the word that starts every session: "Boot." From here the cascade runs (PROJECT_INSTRUCTIONS.md, MARK_CASCADE).

## 4. Guide it to the end
- Right after the OK, build block 1. The owner came for the page, not for the files: in Claude chat without a connected folder, build first and hand the memory files over together at the close (harness-close).
- One block at a time. At the end of each: what is ready (show it), what is next, what you need from the owner. Then wait for the OK.
- What you do not know (name, phone, prices) stays a marked gap in the work; ask for it in the block that needs it.
- The project ends when "done", as written in the proposal, is checked in front of the owner. Until then, every reply says which block we are in.

## Yours, not the owner's
- The system: structure, files, folders, where each thing goes. It comes with the kit.
- Classifying: rules come from what the owner says and corrects; processes are mapped as you work; universal or project-only is your call. Interpret, classify, record; do not turn any of it into a question.

## Wrong / right (real cases)
Wrong: this kit's own first draft opened with seven questions: purpose, who decides, folders, what must never happen, what is decided, what repeats, which tools. The owner rejected it: most of it cannot be answered by someone who is not an expert, and the rest the agent can find or map.
Right: start from the prompt and propose the project. The agent clarifies what it needs as it always does; the kit only organizes where the output goes.

Wrong: an edit began with "back up first"; the copy failed because the backups folder did not exist, and the edit went ahead without a copy.
Right: kickstart creates both backups folders and checks them. An edit whose backup fails stops.

## Never
- Overwrite an existing file, or another project's section in `shared\`.
- Rewrite Part 1 for one project. A change to Part 1 is made with the owner, in every project.
- Put a password, token or key in any harness file.
- Invent purpose, rules or people. Unknown stays a `<placeholder>`.
