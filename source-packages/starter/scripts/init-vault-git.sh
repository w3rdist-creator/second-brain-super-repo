#!/usr/bin/env bash
set -euo pipefail

VAULT_PATH="${1:-$HOME/Documents/Second Brain}"
REMOTE_URL="${2:-}"

if [ -z "$REMOTE_URL" ]; then
  echo "Usage: $0 <vault-path> <git-remote-url>"
  echo "Example: $0 "$HOME/Documents/Second Brain" git@github.com:USERNAME/Second-Brain.git"
  exit 1
fi

cd "$VAULT_PATH"
if [ ! -d .git ]; then
  git init
fi
git branch -M main
if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE_URL"
else
  git remote add origin "$REMOTE_URL"
fi

git status --short --branch
git add .
git diff --cached --check
git commit -m "Initial Second Brain OS vault" || echo "Nothing to commit."
git push -u origin main
