# Tools setup: what the agent needs and how to add it

The harness is files on disk. The agent needs tools that **read, search, edit by anchor and run commands** on that disk. Everything else is per project.

## 1. The minimum set
| Need | Why | Examples |
|---|---|---|
| Read a file, or part of it | Boot reads the tail of the agenda, not all of it | Claude Code: built in. Claude Desktop: a filesystem MCP server |
| Search inside files | The index and troubleshooting are searched, not read whole | `grep`/`rg`; a search MCP |
| Edit a stretch, by exact text | Shared files are never rewritten whole | Claude Code `Edit`; an MCP with an "edit block" tool |
| Append at the end | Agenda entries | The same edit tool, or an append command |
| Run a command | Backups, git, long jobs | Claude Code `Bash`; a shell MCP (PowerShell, bash) |
| Notify when a long job ends | No polling | See `docs/bell.md` |

## 2. Forbid what rewrites whole
A tool whose only write is "replace the whole file" will, sooner or later, be called by an agent that read only part of a big file. The rest is lost silently.
- If a server offers both "write file" and "edit block", the rules say: "write file" only for **new** files.
- If a server has no edit-by-anchor at all, put it in `tools.md` Part 6 as forbidden for existing files, with the reason.
- In a shell, prefer commands that edit a match or append; never redirect output over an existing shared file.

## 3. Adding an MCP server
**Claude Code:** `claude mcp add <name> -- <command> [args]` (add `--scope user` to have it in every project). `claude mcp list` shows what is connected.

**Claude Desktop:** Settings → Developer → Edit Config opens `claude_desktop_config.json`. Add the server under `mcpServers`, save, restart the app:
```json
{
  "mcpServers": {
    "<name>": { "command": "<program>", "args": ["<arg1>", "<arg2>"] }
  }
}
```
Check the server's own page for its exact command and arguments; they differ per server.

**Keys and tokens:** the owner types them, in the config or an environment variable on their machine. They never pass through the chat, and never go into the harness files. The harness records only *where* the configuration lives (a path), never its contents.

## 4. Test each tool, then record it
1. One **read-only** call per tool (list a folder, read a small file, search one word). A test never sends or publishes anything.
2. In `shared/tools.md`: the tool's line on the board (Part 1) with the result and the date; its own section (`MARK_TOOLS_<NAME>`): what it is for, what not to use it for, read-only or writes, known traps.
3. Fill the "quick decision" block in Part 2 of `tools.md` with the tools you now have.
4. A tool that failed goes to Part 6 with the error, and the error to `troubleshooting.md`.
5. A line in the log at the end of `tools.md`.

## 5. Each session
- Load each tool before its first use. Loading one function of a server does not load the others.
- A tool that misbehaves gets its trap written in its section the same day, with the date.
