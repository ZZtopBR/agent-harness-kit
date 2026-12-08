# Lesson 4: Give the AI hands: tools with a preview and an order

## What you learn
How to let an agent operate a real application through tools (an MCP server) without letting it act on its own.

## Why it works
An agent that can only talk makes you the hands. In one application, a single MCP server with 36 tools lets the agent run the whole app, and nothing leaves without a preview and the owner's order.

## Step by step
1. Split every tool in two kinds: tools that read, and tools that change something.
2. Reading is free. The agent uses it without asking.
3. Every changing tool has a twin: `preview` returns exactly what would go out, plus a short code.
4. The real tool only runs with that code and with the owner's own words in an `order` field.
5. One order, one action. A new batch needs a new order.

## Template to copy
```text
post_preview(text, image)   -> {"code": "A1B2C3", "text": "...", "valid_until": "..."}
post_publish(code, order)   -> refuses if the code is unknown, expired, already used, or order is empty
```
Rule 10 of the kit: show before it goes outward ([rules](../docs/rules.md)).

---
Part of [agent-harness-kit](https://github.com/ZZtopBR/agent-harness-kit) (MIT). Built at TrustForge Solutions: https://t-forge.net
Video for this lesson: _link goes here when the video is published_
