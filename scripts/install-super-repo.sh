#!/usr/bin/env bash
set -euo pipefail
VAULT="${1:-}"
if [ -z "$VAULT" ]; then echo "Usage: $0 /path/to/ObsidianVault" >&2; exit 2; fi
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$VAULT"
[ -d "$ROOT/source-packages/starter/vault-template" ] && rsync -a "$ROOT/source-packages/starter/vault-template/" "$VAULT/"
[ -d "$ROOT/source-packages/powerpack/vault-addons" ] && rsync -a "$ROOT/source-packages/powerpack/vault-addons/" "$VAULT/"
for pack in research deep-timeline markets product-os agent-ops personal-os learning-os simulation-lab; do
  [ -d "$ROOT/packs/$pack/vault" ] && rsync -a "$ROOT/packs/$pack/vault/" "$VAULT/"
done
mkdir -p "$VAULT/System"
printf '%s\n' "# Super Repo Installation Log" "" "Installed pack: second-brain-super-repo" "Installed at: $(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$VAULT/System/Super Repo Installation Log.md"
echo "Installed Second Brain Super Repo into $VAULT"
