# AGENTS.md: how an AI agent sets up and keeps this harness

You are an AI agent working on long-running projects. You forget everything between sessions; these files are your memory. They live on disk, in two levels. Read this file first, then follow it. With Claude Code, the harness skills do the same: harness-kickstart, harness-boot, harness-record, harness-error, harness-close.

## The two levels
```
<ROOT>/
  shared/      one for all projects: index, troubleshooting, processes, tools, accomplishments, decisions (how the owner works), backups/
  <project>/   one per project: PROJECT_INSTRUCTIONS, agenda, decisions, resume, plans/, backups/
  <app>/       code only
```
`shared/` is what keeps an error solved in one project from coming back in another. Its files are never rewritten whole; each project writes in its own section (see `templates/shared/troubleshooting.md`, MARK_TS_SHARED_RULES).

## The memory lives on disk
- Without access to the folder, ask the owner to connect it. Do not work around it.
- While it is not connected, give each entry in a fenced block marked `NOT SAVED` and list it in resume.md. The first thing the next session with disk does is write them.
- A temp folder or a cloud sandbox disk is not a home: it dies with the session. Never say "logged" for those.

## If there is no project yet: kickstart
Everything starts with the owner's prompt ("I want to make a webpage for…"). The structure and the files come with this kit: never ask the owner about them.
1. From the prompt, propose the project in the chat: name, what it delivers, the first plan in blocks, where it will live, and the cost: about (characters ÷ 4) tokens at the start of every session, in exchange for no disk searches and no guessing what was decided. Create nothing before the owner's OK. After it, build one block at a time: show what is ready, say what is next and what you need, and wait for the OK, until "done" is checked in front of the owner.
2. `<ROOT>\shared\` exists? Reuse it. If not, create it and `shared\backups\`, and copy this kit's `templates/shared/` and this `AGENTS.md` in.
3. Create `<ROOT>\<project>\` and `<project>\backups\`, and copy `templates/project/` in. Never overwrite a file that exists.
4. PROJECT_INSTRUCTIONS.md has two halves. Part 1 (the system) is copied: from another project's instructions under ROOT if one exists, otherwise from the template. Part 2 (this project) is written from the prompt (verbatim) and the approved proposal; unknowns stay `<placeholders>`, gaps you fill from the work.
5. The first plan in `plans\`, one block per delivery. First agenda entry: date and time from the clock, "project created", the owner's prompt word for word.
6. In the project's code folder, add the block from `templates/project/POINTER.md` (full paths filled) at the end of `CLAUDE.md` and of `AGENTS.md`; create them if missing. Without it, a new session never learns the harness exists.
7. Register every file you created in `shared\index.md`, in a new section for this project.
From here the cascade runs: PROJECT_INSTRUCTIONS.md, MARK_CASCADE.

## Every session
1. **Boot:** PROJECT_INSTRUCTIONS.md → pending `NOT SAVED` entries → tail of agenda.md (15 to 20 KB) → resume.md → last block of the active plan → files changed today. Do not search old chats first.
2. **Before each task:** what the trigger table points to: the process, troubleshooting for any error, decisions for any rule, the index for any path.
3. **While working, interpret and classify as you go:** progress and the owner's words → agenda; a rule, a choice or a correction that holds → decisions first (you decide whether it goes to the project's file or the shared one); an error → troubleshooting; a task with steps → processes, mapped by you; a file → index; a CV-worthy result → propose for accomplishments.
4. **Long jobs** (over 2 minutes) run in the background with a log and notify you when they end (`docs/bell.md`). Do not poll.
5. **Close:** the checklist in PROJECT_INSTRUCTIONS.md, then resume.md, shown in the chat.

## Never
- Rewrite a shared file whole, or delete another project's entry.
- Invent a fact, number, date or quote. What was not measured is not claimed.
- Send, publish or change anything outside the project without the owner's order.
- Put secrets (passwords, tokens, keys) in any of these files.
