#!/usr/bin/env bash
set -euo pipefail

VAULT_PATH="${1:-${OBSIDIAN_VAULT_PATH:-$HOME/Documents/Second Brain}}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

if [ ! -d "$VAULT_PATH" ]; then
  echo "Vault path does not exist: $VAULT_PATH"
  echo "Install the Second Brain OS Starter first or pass the correct vault path."
  exit 1
fi

mkdir -p "$VAULT_PATH/Knowledge" "$VAULT_PATH/System"
cp -R "$ROOT_DIR/vault-addons/Knowledge/." "$VAULT_PATH/Knowledge/"
cp -R "$ROOT_DIR/vault-addons/System/." "$VAULT_PATH/System/"

mkdir -p "$HOME/.hermes/skills/second-brain-os-powerpack"
cp -R "$ROOT_DIR/hermes/skills/." "$HOME/.hermes/skills/second-brain-os-powerpack/"

echo "Second Brain OS Powerpack installed."
echo "Vault: $VAULT_PATH"
echo "Skills: $HOME/.hermes/skills/second-brain-os-powerpack"
echo "Next: run ./scripts/verify-powerpack.sh "$VAULT_PATH""
