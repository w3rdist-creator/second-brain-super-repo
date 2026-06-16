# Git Backup Runbook

## First-time setup

```bash
cd "$OBSIDIAN_VAULT_PATH"
git init
git branch -M main
git remote add origin git@github.com:YOUR_USERNAME/Second-Brain.git
git add .
git commit -m "Initial Second Brain OS vault"
git push -u origin main
```

## Safe commit workflow

```bash
cd "$OBSIDIAN_VAULT_PATH"
git status --short --branch
git diff --check
git add <intended files>
git diff --cached --check
git commit -m "docs: update second brain"
git push
```

## Do not commit

- `.env`
- secrets
- API keys
- Discord bot tokens
- private keys
- Obsidian workspace UI state unless intentional
