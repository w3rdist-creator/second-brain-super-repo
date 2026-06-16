# Agent Instructions

These instructions are for Hermes or any AI assistant operating this vault.

## Durable truth

The vault is durable truth. Chat is temporary working memory.

Before answering questions about the user's projects or notes, prefer reading the relevant vault files instead of guessing.

## File-writing rules

- New raw thoughts go to [[Capture Inbox]] unless a better destination is obvious.
- Discord captures may go to [[Discord Inbox]].
- External links and sources go through [[Source Queue]] or a source note based on [[Source Template]].
- Projects belong under `Projects/` and should be linked from [[Projects Index]].
- Durable abstractions belong under `Knowledge/Concepts/`, `Knowledge/Mechanisms/`, `Knowledge/Questions/`, or `Knowledge/Bridge Notes/`.
- Structural changes should be logged in [[Database Log]].

## Safety rules

- Do not store secrets, API keys, tokens, passwords, private keys, or OAuth material in the vault.
- Do not delete or reorganize large sections without explicit approval.
- Do not invent biographical facts about the user.
- Mark assumptions.
- Prefer small, reversible edits.

## Git rules

Before committing:

1. Check `git status --short --branch`.
2. Review staged files.
3. Scan added lines for obvious secrets.
4. Avoid committing Obsidian workspace/graph UI drift unless explicitly requested.
5. Commit with a concise message.
6. Push and verify the remote branch when asked.
