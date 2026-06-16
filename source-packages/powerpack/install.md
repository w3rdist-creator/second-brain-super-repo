# Install the Powerpack

## Prerequisites

- Hermes Agent installed.
- Second Brain OS Starter installed.
- A local Obsidian vault, recommended path:

```text
$HOME/Documents/Second Brain
```

## Install

PASTE HERE:

```bash
git clone https://github.com/w3rdist-creator/second-brain-os-powerpack.git
cd second-brain-os-powerpack
./scripts/install-powerpack.sh "$HOME/Documents/Second Brain"
./scripts/verify-powerpack.sh "$HOME/Documents/Second Brain"
```

## Start Hermes with the powerpack

PASTE HERE:

```bash
hermes -s market-research-os -s cross-disciplinary-engine
```

## First prompts

```text
Load the market-research-os skill. Create a watchlist thesis note for nuclear energy infrastructure, but keep it research-only and source-grounded.
```

```text
Load the cross-disciplinary-engine skill. Process my latest source queue and extract one concept, one mechanism, one question, and one bridge note.
```

```text
Audit this investment thesis for missing evidence, valuation, catalyst, timing, liquidity, and falsifier checks: ...
```

```text
Turn this article into a source note, then tell me whether it is a project lead, market lead, concept, mechanism, question, or discard: ...
```
