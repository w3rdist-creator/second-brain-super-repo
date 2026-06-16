---
name: discord-second-brain
description: Use Discord as a capture and conversation surface for a Hermes-operated Obsidian second brain.
version: 1.0.0
author: Second Brain OS Starter
license: MIT
metadata:
  hermes:
    tags: [discord, gateway, capture, second-brain]
---

# Discord Second Brain

Use this skill when Discord messages should become durable vault material.

## Principle

Discord is an input/output channel. The vault is the durable system.

## Capture pattern

When the user says to save a thought, append it to `Inbox/Discord Inbox.md` with:

- date/time if available
- channel/context if available
- raw text
- optional classification

## Processing pattern

When asked to process Discord captures:

1. Read `Inbox/Discord Inbox.md`.
2. Classify items.
3. Create/update project, source, concept, question, or bridge notes.
4. Update indexes and `System/Database Log.md` when needed.
5. Report exact paths changed.

## Discord setup reminders

- Use the friend's own Discord bot token.
- Enable Message Content Intent for normal message reading.
- Use numeric allowed user IDs.
- Restart the Hermes gateway after config changes.
- Do not reuse another person's bot token or channels.
