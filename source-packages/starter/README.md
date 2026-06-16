# Second Brain OS Starter

A sanitized starter kit for running Hermes Agent + Obsidian + GitHub + Discord as a personal second-brain operating system.

This repository is intentionally generic. It does not include anyone's private Hermes memory, sessions, cron jobs, Discord tokens, personal notes, financial records, or project-specific content.

## What this gives you

- A clean Obsidian vault template.
- A small Hermes skill pack for operating the vault.
- GitHub setup instructions for backing up the vault.
- Discord bot/gateway setup instructions for chatting with Hermes.
- Bootstrap and verification scripts for macOS.

## What this does not include

- API keys or Discord tokens.
- Hermes auth files.
- Hermes session history.
- Cron jobs or automation that runs without your approval.
- Personal data from the original system.

## Quick start

1. Install Hermes Agent.
2. Copy `vault-template/` to your Obsidian vault location.
3. Initialize a private GitHub repo for the vault.
4. Copy the starter Hermes skills into `~/.hermes/skills/second-brain-os-starter/`.
5. Configure `OBSIDIAN_VAULT_PATH` in `~/.hermes/.env`.
6. Set up your own Discord bot with `hermes gateway setup`.
7. Run `scripts/verify-install.sh`.

See `install.md` for the full walkthrough.
