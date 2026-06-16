#!/usr/bin/env bash
set -euo pipefail
VAULT="${1:-}"; PACK="${2:-}"
if [ -z "$VAULT" ] || [ -z "$PACK" ]; then
  echo "Usage: $0 /path/to/ObsidianVault PACK" >&2
  echo "Packs: starter powerpack research deep-timeline markets product-os agent-ops personal-os learning-os simulation-lab" >&2
  exit 2
fi
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$VAULT"
case "$PACK" in
  starter) SRC="$ROOT/source-packages/starter/vault-template" ;;
  powerpack) SRC="$ROOT/source-packages/powerpack/vault-addons" ;;
  *) SRC="$ROOT/packs/$PACK/vault" ;;
esac
[ -d "$SRC" ] || { echo "Unknown or missing pack: $PACK ($SRC)" >&2; exit 1; }
rsync -a "$SRC/" "$VAULT/"
echo "Installed pack '$PACK' into $VAULT"
