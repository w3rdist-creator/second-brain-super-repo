---
name: obsidian-operating-system
description: Read, write, and maintain the generic Second Brain OS Obsidian vault template.
version: 1.0.0
author: Second Brain OS Starter
license: MIT
metadata:
  hermes:
    tags: [obsidian, vault, notes, knowledge-base]
---

# Obsidian Operating System

Use this skill for filesystem-first work in the starter Obsidian vault.

## Standard folders

- `Inbox/`
- `Sources/`
- `Projects/`
- `Areas/`
- `Knowledge/Concepts/`
- `Knowledge/Mechanisms/`
- `Knowledge/Questions/`
- `Knowledge/Bridge Notes/`
- `Reviews/`
- `System/`

## Editing rules

- Prefer small, anchored edits.
- Preserve raw captures before rewriting them.
- Update indexes when adding new top-level project/source/knowledge notes.
- Update `System/Database Log.md` for meaningful structure changes.
- Use wikilinks for related notes.
- Avoid writing secrets.

## Verification

After edits, check that touched files exist and run a lightweight git/diff check when the vault is a Git repo.
