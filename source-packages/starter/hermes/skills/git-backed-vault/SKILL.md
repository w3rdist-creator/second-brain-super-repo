---
name: git-backed-vault
description: Safely initialize, commit, and push a personal Obsidian vault to GitHub.
version: 1.0.0
author: Second Brain OS Starter
license: MIT
metadata:
  hermes:
    tags: [git, github, obsidian, backup]
---

# Git-Backed Vault

Use this skill when setting up or maintaining GitHub backup for a Second Brain OS vault.

## First-time setup

```bash
cd "$OBSIDIAN_VAULT_PATH"
git init
git branch -M main
git remote add origin git@github.com:USERNAME/Second-Brain.git
git add .
git commit -m "Initial Second Brain OS vault"
git push -u origin main
```

## Safe commit checklist

1. `git status --short --branch`
2. Review changed files.
3. `git diff --check`
4. Stage only intended files.
5. `git diff --cached --check`
6. Run a simple added-line secret scan.
7. Commit.
8. Push.
9. Verify remote branch.

## Never commit

- `.env`
- API keys
- Discord bot tokens
- private keys
- OAuth files
- password-manager exports
- local UI state unless explicitly desired
