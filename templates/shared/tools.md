# TOOLS: which tools exist, how to use them, what is forbidden
<!-- MARK_TOOLS_TOP -->
> Shared by every project. Rules for several projects writing here: `troubleshooting.md`, MARK_TS_SHARED_RULES. How to install a tool: `docs/tools-setup.md` of the kit.

## How to use this guide <!-- MARK_TOOLS_HOW -->
1. The **board** (part 1) says what exists and how each tool was in its last test, with the date.
2. Each tool has its own section, marker `MARK_TOOLS_<NAME>`.
3. **New tool:** test it with one read-only call, create its section, add its line to the board and to the log at the end.
4. **New lesson:** write it in the tool's section, with the date. An error with cause and fix goes to troubleshooting, not here.
5. **A test never sends or publishes anything.**

## Part 1 — Board (last test: <YYYY-MM-DD>) <!-- MARK_TOOLS_BOARD -->
| Tool or server | What it is for | Last test: result | Section |
|---|---|---|---|
| <name> | <one line> | <OK / problem, version, date> | MARK_TOOLS_<NAME> |

## Part 2 — General rules and quick decision <!-- MARK_TOOLS_RULES -->
- Load each tool before its first use in the session.
- Quick decision (fill with your tools):
```
Read a file?          path known → <tool>; path unknown → <search tool>, then <tool>
Search inside files?  <tool>
Edit a file?          a stretch → <edit-by-anchor tool>; a new file → <write tool>
Run a command?        short → <console>; long → background with log + the bell
```

## Part 3 — By area <!-- MARK_TOOLS_AREAS -->
### Files, search and console <!-- MARK_TOOLS_A_FILES -->
### Messages and e-mail <!-- MARK_TOOLS_A_MESSAGES -->
### Web and documents <!-- MARK_TOOLS_A_WEB -->
### Code <!-- MARK_TOOLS_A_CODE -->

### <Tool name> <!-- MARK_TOOLS_<NAME> -->
- **What it does / use it for:** <one line; tasks>
- **Do not use it for:** <tasks, and what to use instead>
- **Read-only or writes?** <and what needs the owner's order>
- **Known traps:** <limits, timeouts; cite troubleshooting entries>

## Part 4 — Skills <!-- MARK_TOOLS_SKILLS -->
| Skill | When it triggers | Last checked |
|---|---|---|

## Part 5 — The machine <!-- MARK_TOOLS_MACHINE -->
- OS, shells, interpreters (with full paths and versions), where the tool configuration lives (path only; never its secrets).

## Part 6 — Outside the guide: forbidden, with problems, not tested, retired <!-- MARK_TOOLS_OUT -->
| Tool | Status | Why (and the owner's words, if banned) | Since |
|---|---|---|---|

## Log of the guide <!-- MARK_TOOLS_LOG -->
- <YYYY-MM-DD>: <what changed>
