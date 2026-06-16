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

echo "Checking powerpack in vault: $VAULT_PATH"
if [ ! -d "$VAULT_PATH" ]; then
  echo "Vault directory missing: $VAULT_PATH"
  exit 1
fi

check_file "Knowledge/Market Research OS/Market Research OS Index.md"
check_file "Knowledge/Market Research OS/Thesis Ledger Template.md"
check_file "Knowledge/Market Research OS/Company Diligence Loop.md"
check_file "Knowledge/Market Research OS/Crypto Protocol Diligence Loop.md"
check_file "Knowledge/Market Research OS/Quant Signal Audit Loop.md"
check_file "Knowledge/Cross-Disciplinary System/Cross-Disciplinary Engine.md"
check_file "System/Loop Library/Loop Library Index.md"
check_file "System/Rubrics/Evidence Quality Rubric.md"
check_file "System/Rubrics/Market Thesis Promotion Rubric.md"

if [ -d "$HOME/.hermes/skills/second-brain-os-powerpack" ]; then
  echo "Powerpack skills: installed"
else
  echo "Powerpack skills missing at $HOME/.hermes/skills/second-brain-os-powerpack"
  FAIL=1
fi

if command -v hermes >/dev/null 2>&1; then
  echo "Hermes CLI: $(command -v hermes)"
else
  echo "Hermes CLI not found in PATH"
  FAIL=1
fi

if [ "$FAIL" -eq 0 ]; then
  echo "Powerpack verification passed."
else
  echo "Powerpack verification failed."
fi
exit "$FAIL"
