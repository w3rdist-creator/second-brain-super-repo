# GitHub Vault Setup

Use a private repository for your personal vault.

## Create remote repo

Create a new GitHub repository, for example:

```text
YOUR_USERNAME/Second-Brain
```

Private is recommended.

## Initialize local vault

PASTE HERE:

```bash
cd "$HOME/Documents/Second Brain"
git init
git branch -M main
git remote add origin git@github.com:YOUR_USERNAME/Second-Brain.git
git add .
git commit -m "Initial Second Brain OS vault"
git push -u origin main
```

## Daily safe push

PASTE HERE:

```bash
cd "$HOME/Documents/Second Brain"
git status --short --branch
git diff --check
git add <intended files>
git diff --cached --check
git commit -m "docs: update second brain"
git push
```

## Keep out of Git

- tokens
- `.env`
- private keys
- secrets
- local workspace UI files
- giant generated exports
