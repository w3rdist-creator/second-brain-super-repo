#!/usr/bin/env bash
set -euo pipefail

VAULT_PATH="${1:-${OBSIDIAN_VAULT_PATH:-$HOME/Documents/Second Brain}}"
FAIL=0

check_file() {
  local p="$1"
  if [ ! -e "$VAULT_PATH/$p" ]; then
    echo "MISSING: $p"
    FAIL=1
  else
    echo "OK: $p"
  fi
}

echo "Checking vault: $VAULT_PATH"
if [ ! -d "$VAULT_PATH" ]; then
  echo "Vault directory missing: $VAULT_PATH"
  exit 1
fi

check_file "00 Start Here.md"
check_file "Second Brain OS.md"
check_file "Inbox/Capture Inbox.md"
check_file "Inbox/Discord Inbox.md"
check_file "Sources/Source Queue.md"
check_file "Projects/Projects Index.md"
check_file "System/Agent Instructions.md"
check_file "System/Database Log.md"
check_file ".gitignore"

if [ -d "$VAULT_PATH/.git" ]; then
  echo "Git repo: yes"
  (cd "$VAULT_PATH" && git status --short --branch)
else
  echo "Git repo: not initialized yet"
fi

if [ -d "$HOME/.hermes/skills/second-brain-os-starter" ]; then
  echo "Starter skills: installed"
else
  echo "Starter skills: missing at $HOME/.hermes/skills/second-brain-os-starter"
  FAIL=1
fi

if command -v hermes >/dev/null 2>&1; then
  echo "Hermes CLI: $(command -v hermes)"
else
  echo "Hermes CLI not found in PATH"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then
  echo "Verification passed."
else
  echo "Verification failed. See missing items above."
fi
exit "$FAIL"
