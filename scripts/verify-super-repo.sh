#!/usr/bin/env bash
set -euo pipefail
VAULT="${1:-}"
if [ -z "$VAULT" ]; then echo "Usage: $0 /path/to/ObsidianVault" >&2; exit 2; fi
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$ROOT/scripts/verify-vault-links.py" "$VAULT"
python3 "$ROOT/scripts/verify-no-private-markers.py" "$VAULT"
echo "Second Brain Super Repo verification passed for $VAULT"
