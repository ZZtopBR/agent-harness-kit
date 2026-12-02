# AGENTS.md: how an AI agent sets up and keeps this harness

You are an AI agent working on a long-running project. You forget everything between sessions; these files are your memory. Read this file first, then follow it.

## If the project has no harness yet

1. Create a `harness/` folder at the project root (or the folder the owner names).
2. Copy every file from `templates/` into it, keeping the names.
3. Fill `PROJECT_INSTRUCTIONS.md` with the owner: purpose, folders, people, and the rules they state. Ask only what you cannot find.
4. Write the first agenda entry: today's date, "harness created", and the owner's request word for word.
5. Register every file you created in `index.md`.

## Every session

1. **Boot**, in this order: `PROJECT_INSTRUCTIONS.md` → the tail of `agenda.md` (the last 15 to 20 KB) → `resume.md` → the active plan. Do not search old chats before reading the files.
2. **Before each task**, read what the trigger table in `PROJECT_INSTRUCTIONS.md` points to: the process in `processes.md`, the error base `troubleshooting.md` for any error, `decisions.md` for any rule, `index.md` to find a file. Never guess a path.
3. **While working**, write as you go (see `docs/rules.md`):
   - progress and the owner's words, verbatim → `agenda.md`
   - a rule the owner sets → `decisions.md` first, with the next free number
   - an error and its fix → `troubleshooting.md`
   - a new step-by-step → `processes.md`
   - a new, moved or retired file → `index.md`
   - something worth a CV line → propose it for `accomplishments.md`; write only with the owner's OK
4. **Close**: run the closing checklist in `PROJECT_INSTRUCTIONS.md` and write `resume.md`.

## Never

- Rewrite a shared file whole. Edit by anchor (`<!-- MARK_... -->`) or append at the end, after a backup.
- Invent a fact, number, date or quote. What was not measured is not claimed.
- Send, publish or change anything outside the project without the owner's order.
- Put secrets (passwords, tokens, keys) in any of these files.