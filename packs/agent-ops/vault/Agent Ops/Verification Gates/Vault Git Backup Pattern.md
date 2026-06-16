# Vault Git Backup Pattern

Use Git as an audit and backup layer for Obsidian vaults.

## Safe backup checklist

1. Inspect `git status --short --branch`.
2. Exclude UI/local noise such as transient workspace state unless intentionally changed.
3. Run a secret-like added-line scan before committing.
4. Run Markdown link verification for touched notes.
5. Run `git diff --check`.
6. Commit scoped, coherent changes.
7. Push and verify local HEAD equals remote HEAD.

## Guardrails

- Do not commit `.env`, credentials, private keys, tokens, or local session dumps.
- Do not claim backup succeeded until remote SHA is verified.
- If the tree has unrelated dirty files, stage only the intended paths.
