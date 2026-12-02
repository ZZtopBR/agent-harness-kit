# The rules that make the harness work

These rules come from real long-running projects, where one agent worked across hundreds of sessions. Each one exists because its absence caused a real loss.

## 1. Write first, in the right place
Every fact has one home (see the sources table in `PROJECT_INSTRUCTIONS.md`). Other files cite it; they never copy it. A decision copied into three files will be edited in one and contradicted in the other two.

## 2. Never rewrite a shared file whole
Edit by anchor or append at the end. Large files hold months of history; a full rewrite by an agent that read only part of the file silently deletes the rest.
- Each section carries a marker: `<!-- MARK_<AREA>_<NAME> -->`. Edits anchor on markers, never on line numbers.
- Check that the anchor text is unique before editing.
- References between files cite the marker of the destination.

## 3. Back up before editing
Copy the file to `backups/` before the edit, as a separate step. If the edit goes wrong, the copy is the way back.

## 4. Check before and after
Read the current state before writing. After writing, read it back and compare field by field. A tool that says "200 OK" has not proven anything.

## 5. Quote the owner verbatim
The agenda keeps the owner's words exactly as written, with the time. Paraphrases drift; quotes settle arguments months later.

## 6. Numbered decisions, one source of numbers
Decision numbers come only from the "next free number" table, and the table moves in the same edit. Two sessions that pick numbers from memory will collide.

## 7. Errors are an asset
Every error, including the agent's own, gets an entry with symptom, proven cause, fix and prevention. Search the error base before solving anything: most errors come back.

## 8. Show before it goes outward
Anything that leaves the project (an email, a post, a change in a public profile, a commit to a public repository) is shown to the owner first. The owner's order is the approval; do not ask twice.

## 9. Secrets never enter the harness
Passwords, tokens and keys are typed by the owner where they are needed. They never go into these files, logs or chats.

## 10. Long jobs report back
A job that takes more than a couple of minutes runs in the background with a log and notifies the agent when it ends. The agent reads the log before acting; it does not poll.