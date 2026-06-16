#!/usr/bin/env bash
set -euo pipefail

VAULT_PATH="${OBSIDIAN_VAULT_PATH:-$HOME/Documents/Second Brain}"
TITLE="${1:-New Market Thesis}"
SAFE_TITLE="$(printf '%s' "$TITLE" | tr '/:' '--')"
DATE="$(date +%Y-%m-%d)"
DEST="$VAULT_PATH/Knowledge/Market Research OS/Theses/$DATE - $SAFE_TITLE.md"
mkdir -p "$(dirname "$DEST")"
if [ -e "$DEST" ]; then
  echo "Already exists: $DEST"
  exit 1
fi
cat > "$DEST" <<EOF
# $TITLE

## Status

research_lead

## One-line thesis


## Source spine

| Source | Type | Why credible | Key claim | Limits |
|---|---|---|---|---|
|  |  |  |  |  |

## Mechanism

What has to be true structurally?

## Universe

Relevant sectors, assets, companies, protocols, or instruments.

## Evidence


## Valuation / market structure


## Catalyst and timing


## Risks and falsifiers


## Decision

watch / needs_data / invalid / paper_candidate / no_action

## Review date


EOF

echo "$DEST"
