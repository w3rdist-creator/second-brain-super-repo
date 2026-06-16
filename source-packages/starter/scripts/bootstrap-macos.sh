#!/usr/bin/env bash
set -euo pipefail

VAULT_PATH="${1:-$HOME/Documents/Second Brain}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

mkdir -p "$VAULT_PATH"
cp -R "$ROOT_DIR/vault-template/." "$VAULT_PATH/"

mkdir -p "$HOME/.hermes/skills/second-brain-os-starter"
cp -R "$ROOT_DIR/hermes/skills/." "$HOME/.hermes/skills/second-brain-os-starter/"

ENV_FILE="$HOME/.hermes/.env"
mkdir -p "$HOME/.hermes"
touch "$ENV_FILE"
if ! grep -q '^OBSIDIAN_VAULT_PATH=' "$ENV_FILE" 2>/dev/null; then
  printf '
OBSIDIAN_VAULT_PATH=%s
' "$VAULT_PATH" >> "$ENV_FILE"
fi

echo "Second Brain OS starter installed."
echo "Vault: $VAULT_PATH"
echo "Skills copied to: $HOME/.hermes/skills/second-brain-os-starter"
echo "Next: create a private GitHub repo and run github/github-vault-setup.md commands."
