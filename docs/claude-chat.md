# Claude chat: the same kit on claude.ai and Claude Desktop

The five skills work in the chat too. What changes is where the memory files live, because a chat's sandbox does not keep files after the session.

## Install (once, about 1 minute)

1. In the left sidebar, open **Plugins** (it used to be called **Customize**).
2. **Add** → **Add marketplace** → **Add from a repository**, and paste `ZZtopBR/agent-harness-kit`.
3. In **Discover**, find `agent-harness-kit` and click **Add**. The five skills come in at once, with their templates.
4. The skills create files, so **Settings → Capabilities → "Code execution and file creation"** has to be on.

### Without the Plugins menu

Download the five ZIPs from [`chat/`](../chat/): `harness-kickstart.zip`, `harness-boot.zip`, `harness-record.zip`, `harness-error.zip`, `harness-close.zip`. Then **Customize → Skills → "+" → Create skill → Upload a skill**, one ZIP at a time. `harness-kickstart.zip` carries the templates and `AGENTS.md` inside it, because an uploaded skill cannot see the rest of this repository.

## Start a project

1. In a new chat, say what you want: *"I want a webpage for my pet shop, with orders on WhatsApp."* If Claude starts building without showing a plan, begin with the word *"Kickstart."*
2. The kickstart proposes the project: what it delivers, the first plan in blocks, and what the instructions cost in tokens. You approve or correct.
3. It builds one block at a time: shows what is ready, says what is next, and waits for your OK.
4. For the memory, it writes `PROJECT_INSTRUCTIONS.md` in two halves. Create a **Project** in Claude and paste them into the project's instructions.
5. From then on, start every chat in that project with: *"Boot."*

## Where the files live

| You use | The memory files | What you do |
|---|---|---|
| Claude Desktop with a connected folder | On disk, in that folder, as in Claude Code | Nothing. The skills read and write them. |
| claude.ai on the web, no folder | Handed to you as downloads | Keep them in a folder of yours and add them to the project's knowledge. At each close, the agent hands over the files that changed: replace them. |

Without a folder, the memory is as current as the last files you replaced. The skills say this plainly and never call a sandbox file "saved".

## Sources

- [Use plugins in Claude](https://support.claude.com/en/articles/13837440-use-plugins-in-claude) (menu path)
- [How to create custom skills](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills) (upload format, menu path)
- [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills) (plans, code execution setting)

Menu names change over time; if one is not where this page says, the pages above are the reference.

## Rebuild the ZIPs

After changing a skill or a template: `python scripts/build_chat_zips.py` from the repository root. Then `python scripts/check_kit.py` (needs `pip install pyyaml`) confirms the ZIPs match the skills; GitHub runs the same check on every push.
