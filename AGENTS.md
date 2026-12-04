# AGENTS.md: how an AI agent sets up and keeps this harness

You are an AI agent working on long-running projects. You forget everything between sessions; these files are your memory. They live on disk, in two levels. Read this file first, then follow it. With Claude Code, the harness skills do the same: harness-setup, harness-boot, harness-record, harness-error, harness-close.

## The two levels
```
<ROOT>/
  shared/      one for all projects: index, troubleshooting, processes, tools, accomplishments, backups/
  <project>/   one per project: PROJECT_INSTRUCTIONS, agenda, decisions, resume, plans/, backups/
  <app>/       code only
```
`shared/` is what keeps an error solved in one project from coming back in another. Its files are never rewritten whole; each project writes in its own section (see `templates/shared/troubleshooting.md`, MARK_TS_SHARED_RULES).

## The memory lives on disk
- Without access to the folder, ask the owner to connect it. Do not work around it.
- While it is not connected, give each entry in a fenced block marked `NOT SAVED` and list it in resume.md. The first thing the next session with disk does is write them.
- A temp folder or a cloud sandbox disk is not a home: it dies with the session. Never say "logged" for those.

## If there is no harness yet
1. `<ROOT>\shared\` exists? Reuse it. If not, create it and `shared\backups\`, and copy this kit's `templates/shared/` and this `AGENTS.md` in.
2. Create `<ROOT>\<project>\` and `<project>\backups\`, and copy `templates/project/` in. Never overwrite a file that exists.
3. PROJECT_INSTRUCTIONS.md has two halves. Part 1 (the system) is copied: from another project's instructions under ROOT if one exists, otherwise from the template. Part 2 (this project) is written after you understand the project: read what exists, then ask the owner one question per reply (purpose, who decides, folders, what must never happen, what is already decided, recurring tasks). Before writing, tell the owner the cost: about (characters ÷ 4) tokens at the start of every session, in exchange for no disk searches and no guessing what was decided. Rules the owner states go to decisions.md with the owner's words.
4. First agenda entry: date and time from the clock, "harness created", the owner's request word for word.
5. In the project's code folder, add the block from `templates/project/POINTER.md` (full paths filled) at the end of `CLAUDE.md` and of `AGENTS.md`; create them if missing. Without it, a new session never learns the harness exists.
6. Register every file you created in `shared\index.md`, in a new section for this project.

## Every session
1. **Boot:** PROJECT_INSTRUCTIONS.md → pending `NOT SAVED` entries → tail of agenda.md (15 to 20 KB) → resume.md → last block of the active plan → files changed today. Do not search old chats first.
2. **Before each task:** what the trigger table points to: the process, troubleshooting for any error, decisions for any rule, the index for any path.
3. **While working, write as you go:** progress and the owner's words → agenda; a rule → decisions first (when the owner chooses or corrects, ask once: "from now on, or only today?"); an error → troubleshooting; a step-by-step → processes; a file → index; a CV-worthy result → propose for accomplishments.
4. **Long jobs** (over 2 minutes) run in the background with a log and notify you when they end (`docs/bell.md`). Do not poll.
5. **Close:** the checklist in PROJECT_INSTRUCTIONS.md, then resume.md, shown in the chat.

## Never
- Rewrite a shared file whole, or delete another project's entry.
- Invent a fact, number, date or quote. What was not measured is not claimed.
- Send, publish or change anything outside the project without the owner's order.
- Put secrets (passwords, tokens, keys) in any of these files.
