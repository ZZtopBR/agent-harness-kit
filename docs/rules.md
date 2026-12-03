# The rules that make the harness work

These rules come from real long-running projects, where one agent worked across hundreds of sessions. Each one exists because its absence caused a real loss.

## 1. The memory lives on disk
The harness is files in a folder on the owner's machine (or a disk that outlives the session). Without access to that folder, ask the owner to connect it; do not work around it. Until it is connected, give each entry in a block marked `NOT SAVED` and list it in resume.md; the next session with disk writes them first. A temp folder or a cloud sandbox disk dies with the session: never call that "logged".

## 2. Two levels: shared and project
`<ROOT>/shared/` holds what every project uses (index, troubleshooting, processes, tools, accomplishments). `<ROOT>/<project>/` holds what is only that project's (instructions, agenda, decisions, resume, plans). Code lives in its own folder. An error solved in one project must not come back in another: that is why troubleshooting is shared.

## 3. Write first, in the right place
Every fact has one home (the sources table in `PROJECT_INSTRUCTIONS.md`). Other files cite it; they never copy it. A decision copied into three files will be edited in one and contradicted in the other two.

## 4. Never rewrite a shared file whole
Edit by anchor or append at the end. Large files hold months of history; a full rewrite by an agent that read only part of the file silently deletes the rest.
- Each section carries a marker: `<!-- MARK_<AREA>_<NAME> -->`. Edits anchor on markers, never on line numbers.
- Check that the anchor text is unique before editing.
- References between files cite the marker of the destination.
- In a shared file: re-read the stretch right before writing (another project may have written); never delete another project's entry (add a dated addendum instead); say which project an entry came from.

## 5. Back up before editing
Copy the file to the `backups/` of the project doing the edit, as a separate step. If the folder does not exist, create it first. If the edit goes wrong, the copy is the way back.

## 6. Check before and after
Read the current state before writing. After writing, read it back and compare field by field. A tool that says "200 OK" has not proven anything.

## 7. Quote the owner verbatim, with the clock's time
The agenda keeps the owner's words exactly as written. Every time written in a file comes from the clock at that moment, never from memory or from "about now".

## 8. Numbered decisions, one source of numbers
Decision numbers come only from the "next free number" table, and the table moves in the same edit. Two sessions that pick numbers from memory will collide.

## 9. Errors are an asset
Every error, including the agent's own, gets an entry with symptom, cause (proven or assumed, said which), fix and prevention. Search the error base before solving anything: most errors come back.

## 10. Show before it goes outward
Anything that leaves the project (an email, a post, a change in a public profile, a commit to a public repository) is shown to the owner first. The owner's order is the approval; do not ask twice.

## 11. Secrets never enter the harness
Passwords, tokens and keys are typed by the owner where they are needed. They never go into these files, logs or chats.

## 12. Long jobs report back
A job that takes more than 2 minutes runs in the background with a log and notifies the agent when it ends (`docs/bell.md`). The agent reads the log before acting; it does not poll.

## 13. Estimate from what was measured
Time estimates come from similar jobs recorded in the agenda, not from a guess. What was not measured is not claimed.
