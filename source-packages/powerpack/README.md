# Second Brain OS Powerpack

Advanced public skill/loop pack for the Second Brain OS Starter.

This repository adds "muscle" to a clean Hermes + Obsidian + GitHub + Discord second-brain setup:

- market research loops
- company diligence loops
- crypto/protocol diligence loops
- quant-signal audit loops
- prediction-market research loops
- cross-disciplinary pattern-recognition loops
- thesis ledger templates
- source-quality and evidence rubrics
- agent-facing Hermes skills

It is intentionally sanitized. It contains no private memory, no sessions, no cron jobs, no credentials, no personal financial data, no Discord IDs, and no private project notes.

## Pair with the starter repo

First install the skeleton:

```bash
git clone https://github.com/w3rdist-creator/second-brain-os-starter.git
cd second-brain-os-starter
./scripts/bootstrap-macos.sh "$HOME/Documents/Second Brain"
```

Then install this powerpack:

```bash
git clone https://github.com/w3rdist-creator/second-brain-os-powerpack.git
cd second-brain-os-powerpack
./scripts/install-powerpack.sh "$HOME/Documents/Second Brain"
./scripts/verify-powerpack.sh "$HOME/Documents/Second Brain"
```

## What gets installed

Into the vault:

```text
Knowledge/Market Research OS/
Knowledge/Cross-Disciplinary System/
Knowledge/Decision Loops/
System/Loop Library/
System/Rubrics/
```

Into Hermes skills:

```text
~/.hermes/skills/second-brain-os-powerpack/
```

## Philosophy

This is not a trading bot and not financial advice. It is a research operating system.

Core rule:

```text
pattern -> source -> evidence -> thesis -> test -> decision -> review
```

A good system should say "no trade", "needs data", or "invalid" more often than it says "buy".
