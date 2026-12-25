# TROUBLESHOOTING: errors with cause and fix, by technical section
<!-- MARK_TS_TOP -->
> Shared by every project. Never rewritten whole: a new entry goes at the end of its section.

## Start here: paste this line in your project instructions <!-- MARK_TS_PASTE -->
The agent only opens this file if its instructions say where it is, with the full path. Save this file and [processes.md](processes.md) in `C:\AI\`, copy the line and paste it once in each project:

```text
Any error: search C:\AI\troubleshooting.md first. After the fix, write the entry yourself: symptom, cause, fix, check, process, prevention. Then add the prevention as a step in that process, in C:\AI\processes.md. Do not ask.
```

| Tool | Where to paste the line |
|---|---|
| Claude Projects (chat) | the project's Instructions |
| Claude Code | `CLAUDE.md` at the root of the project |
| Other coding agents | `AGENTS.md` at the root of the project |

Saved them in another folder? Write its full path in the line, in both places (on a Mac: `/Users/you/AI/troubleshooting.md`). The agent must be able to read and write both files. Full lesson: https://github.com/ZZtopBR/agent-harness-kit/blob/main/lessons/12-same-mistake-never-twice.md

## How to use <!-- MARK_TS_HOW -->
1. **Before solving an error:** search here by the error text, then by family (the tool, the file, the kind of failure). A new symptom can be an old cause.
2. **After solving:** write the entry at the end of its technical section. Then add its prevention as a step in the process where the error happened (`processes.md`), with the entry number next to it.
3. **Sections are technical, not per project:** the entry goes to the section of the technology or process where it happened, whatever the project.
4. **Entry code:** `TS-<n>`, one sequence for all projects. Next free: **TS-001**. Re-read this line right before using a number and move it in the same edit.
5. **The agent's own process mistakes** (said without checking, did not read first, did not ask) go to the last section, even when they happened inside a technical subject.

## Several projects writing here <!-- MARK_TS_SHARED_RULES -->
The same rules hold for every shared file (processes, index, tools, accomplishments).
1. Never rewrite the file whole. Only two writes are valid: append an entry at the end of a section, or edit a stretch of one entry.
2. Read at write time: re-read the stretch right before writing; another session may have written since.
3. Anchor on the section or entry marker, never on a line number: lines move when another project writes.
4. A new entry says where it came from: project, session, date.
5. Two projects took the same number? Whoever notices changes their own, never the other's.
6. Another project's entry is never deleted or rewritten. To correct or complete it, add a dated addendum inside it. An entry in the wrong section moves whole.
7. Back up before editing a stretch, into the backups folder of the project that is writing.
8. Every project points here from its instructions, with the full path. No project keeps its own troubleshooting.

## Index of sections <!-- MARK_TS_INDEX -->
| Section | Marker |
|---|---|
| <Technology or process> | MARK_TS_S_<AREA> |
| Agent process mistakes | MARK_TS_S_AGENT |

---

## <Technology or process> <!-- MARK_TS_S_<AREA> -->

### TS-000 — <symptom in one line> (<YYYY-MM-DD>) <!-- MARK_TS_000 -->
- **Came from:** <project>, <session>, <date>
- **Process:** <the process and the step where it happened>
- **Symptom:** <what was seen; exact error text>
- **Cause:** proven (<by what>) | assumed (<why it is not proven>)
- **Fix:** <what changed, where; the command or the file>
- **Check:** <what caught it; what proves the fix>
- **Prevention:** <the rule or check that stops it from coming back; added to PROCESS <n>, step <n>>

## Agent process mistakes <!-- MARK_TS_S_AGENT -->
