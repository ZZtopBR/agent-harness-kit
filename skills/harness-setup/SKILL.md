---
name: harness-setup
description: Set up the file-based project memory (shared index, error base, processes and tools; per-project agenda, decisions and resume) for a project that has none. Use when the owner says "set up the harness" or "create the project memory", or when harness-boot finds no harness.
---

# harness-setup

Give this project a memory that outlives your session, on disk, in two levels. Keep it small: the owner fills it over time.

## Where the kit is
Installed as a Claude Code plugin: `${CLAUDE_PLUGIN_ROOT}/`. Otherwise: the folder where the owner put this repository. Below, `<KIT>` is that folder.

## Steps
1. Find ROOT (the folder that holds the owner's projects). No access to it? Ask the owner to connect it; do not work around it.
2. `<ROOT>\shared\` exists? Reuse it. If not, create it and `shared\backups\`, and copy `<KIT>/templates/shared/` in, plus `<KIT>/AGENTS.md` (agents without skills read it there).
3. Create `<ROOT>\<project>\` and `<project>\backups\`; copy `<KIT>/templates/project/` in. Check that both backups folders exist before going on.
4. Never overwrite a file that exists: an existing file is history.
5. Fill PROJECT_INSTRUCTIONS.md from what you can read (README, docs, the request). Ask the owner only what you cannot find: purpose, who decides, folders, rules they already follow.
6. First agenda entry: date and time from the clock, "harness created", the owner's request word for word.
7. Add a section for this project to `shared\index.md` and register every file you created, full path.
8. Tell the owner the word that starts every session: "Boot."

## Wrong / right (real case)
Wrong: an edit began with "back up first"; the copy failed because the backups folder did not exist, and the edit went ahead without a copy.
Right: setup creates both backups folders and checks them. An edit whose backup fails stops.

## Never
- Overwrite an existing file, or another project's section in `shared\`.
- Put a password, token or key in any harness file.
- Invent purpose, rules or people. Unknown stays a `<placeholder>` for the owner.
