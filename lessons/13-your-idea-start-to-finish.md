[← 12. The same mistake, never twice](12-same-mistake-never-twice.md) · [All lessons](README.md) · [Português](pt/13-your-idea-start-to-finish.md)

# Lesson 13: Your idea, from start to finish, in Claude chat

**You tell the idea in one sentence. Claude shows the plan, waits for your OK and guides you until it is done.**

![Pieces fly out of a thought cloud marked IDEA, three numbered steps light up and get a check, and the pieces become a finished page on a phone, with a new order arriving.](../assets/lessons/13.webp)

## What you learn
How to add our free plugin to Claude chat and take an idea of yours all the way, with no coding and nothing to install on your computer.

## Why it works
A big idea does not fit in one answer. The plugin teaches Claude to split it into steps, show the plan before starting and stop at the end of each step. You decide; it does the work.

## Step by step
Click a step to open or close it.

<details open>
<summary><b>1. Add the plugin to Claude (once, about 1 minute)</b></summary>

1. In Claude's left sidebar, open **Plugins**.
2. **Add** → **Add marketplace** → **Add from a repository**, and paste:
```text
ZZtopBR/agent-harness-kit
```
3. In **Discover**, find `agent-harness-kit` and click **Add**.
4. The plugin creates files. In **Settings → Capabilities**, keep **Code execution and file creation** on.

The plugin is free, open source (MIT) and asks for no sign-up. You use your own Claude plan; according to Claude's help pages, plugins work on every plan.

</details>

<details>
<summary><b>2. Tell the idea in one sentence</b></summary>

Open a new chat and say what you want to see done, in your own words:
```text
I want a webpage for my pet shop, with orders on WhatsApp.
```
One sentence is enough. Claude asks for the rest when it needs it.

</details>

<details>
<summary><b>3. Read the plan before you say yes</b></summary>

Claude answers with the whole project: what it delivers, the steps and where to start. Nothing has been created yet. If something is not what you pictured, say it now: this is when a change costs nothing.

</details>

<details>
<summary><b>4. Say OK and take one step at a time</b></summary>

It builds the first step, shows what is ready, says what comes next and waits. Look, tap, ask for changes. Only then say OK to the next one.

</details>

<details>
<summary><b>5. Give the real data when it asks</b></summary>

Name, services, prices, the areas you serve, the WhatsApp number. It does not make them up: where something is missing, it asks. Not ready yet? Say "use an example" and replace it later.

</details>

<details>
<summary><b>6. Test it as a customer</b></summary>

Open the page on another phone and place an order as a customer would. The button opens WhatsApp with the order already written; the customer is the one who presses send. The step is only done when the order arrives on your phone.

</details>

<details>
<summary><b>7. Close, and go on tomorrow</b></summary>

Say "close". Claude hands you the files: the page and the project's memory (what was done, what you decided, what comes next). Keep them in one folder. To go on another day, create a **Project** in Claude, add those files to it and start with "Boot.".

</details>

## The sentence to copy
Replace what is in brackets:
```text
I want [a webpage / a site / a store / a simple app] for [my business], with [the most important thing it has to do].
```
Three examples:
- I want a webpage for my hair salon, with bookings on WhatsApp.
- I want a menu for my lunch-box kitchen, with the order added up on the spot.
- I want a webpage for my guitar lessons, with this week's schedule.

## Is it working?
The first answer has to be a plan, not a finished page. It ends by asking for your OK.

<details>
<summary><b>If it goes wrong</b></summary>

| What happens | What to do |
|---|---|
| Claude starts building and shows no plan | Open another chat and start the sentence with the word `Kickstart.` |
| The plugin is not in Discover | Check what you pasted: `ZZtopBR/agent-harness-kit`, with no space at the end. |
| You added the plugin a while ago | In Plugins, click **Check for updates** on our entry, or turn on **Sync automatically**. |
| It says it cannot create files | Turn on **Code execution and file creation** in Settings → Capabilities. |
| The page link does not open for anyone else | The page starts private, only for you. Use its share button in Claude. |

</details>

Menu names change over time. If one is not where this lesson says, [Claude's help pages](https://support.claude.com/en/articles/13837440-use-plugins-in-claude) are the reference. The full path, also without the Plugins menu, is in [`docs/claude-chat.md`](../docs/claude-chat.md). Skill: [`skills/harness-kickstart`](../skills/harness-kickstart/SKILL.md).

---
[← 12. The same mistake, never twice](12-same-mistake-never-twice.md) · [All lessons](README.md)

Want this running in your company? Talk to TrustForge: https://t-forge.net/contact/

Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
