---
name: second-brain-os
description: Operate a generic Hermes + Obsidian + GitHub + Discord second-brain system without personal data or autonomous cron assumptions.
version: 1.0.0
author: Second Brain OS Starter
license: MIT
metadata:
  hermes:
    tags: [second-brain, obsidian, git, discord, personal-os]
---

# Second Brain OS

Use this skill when helping operate a friend's clean Second Brain OS starter vault.

## Core doctrine

- Obsidian files are durable truth.
- Chat and Discord are working memory.
- Hermes should write important state to the vault, not just describe it in chat.
- GitHub is the backup/sync layer.
- Discord is an input/output interface, not the source of truth.
- Do not create cron jobs unless the user explicitly asks.
- Do not copy another user's memories, sessions, crons, private paths, credentials, or personal notes.

## Resolve vault path first

Use `OBSIDIAN_VAULT_PATH` from the environment if available. Otherwise ask or use a clear fallback such as `~/Documents/Second Brain` only after verifying it exists.

## Main workflows

### Save a thought

Append raw input to `Inbox/Capture Inbox.md` or `Inbox/Discord Inbox.md` with date/time and short source context.

### Process inbox

Classify captures into:

- project update
- source candidate
- concept
- mechanism
- question
- bridge note
- review item
- discard/archive

Create or update notes and then update `System/Database Log.md` for meaningful structural changes.

### Source ingest

External sources should go through `Sources/Source Queue.md` or a source note based on `Sources/Source Template.md`. Distinguish linked, captured, read, and synthesized.

### Project update

Projects live under `Projects/` and should be linked from `Projects/Projects Index.md`. Each project should have outcome, current state, next actions, decisions, and open questions.

### Git backup

Before committing, verify status, diff checks, staged files, and obvious secret-like added lines. Do not commit `.env`, private keys, tokens, or Obsidian workspace/graph UI drift unless explicitly requested.

## Response style

Report exact changed paths and what was verified. If no file was written, say so.
