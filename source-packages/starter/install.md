# Install: Hermes + Second Brain OS + GitHub + Discord

This guide sets up a friend's fresh Hermes with a clean Second Brain OS vault.

## 0. Requirements

- macOS, Linux, or WSL. The included bootstrap script is macOS-oriented.
- Git installed.
- A GitHub account.
- A Discord account and server where you can add a bot.
- An LLM provider configured through Hermes setup.
- Obsidian installed if you want the visual app experience.

## 1. Install Hermes Agent

PASTE HERE:

```bash
curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash
hermes doctor
hermes setup
hermes model
```

## 2. Create the vault

Choose a vault location. Recommended:

```text
$HOME/Documents/Second Brain
```

From this starter repo:

PASTE HERE:

```bash
./scripts/bootstrap-macos.sh "$HOME/Documents/Second Brain"
```

Or manually copy:

PASTE HERE:

```bash
mkdir -p "$HOME/Documents/Second Brain"
cp -R vault-template/. "$HOME/Documents/Second Brain/"
```

## 3. Tell Hermes where the vault is

Open or create `~/.hermes/.env` and add:

PASTE HERE:

```env
OBSIDIAN_VAULT_PATH=/Users/YOUR_MAC_USERNAME/Documents/Second Brain
```

Use your real username/path. Do not paste someone else's path.

## 4. Install the starter skills

PASTE HERE:

```bash
mkdir -p "$HOME/.hermes/skills/second-brain-os-starter"
cp -R hermes/skills/. "$HOME/.hermes/skills/second-brain-os-starter/"
hermes skills list
```

Then start a fresh Hermes session and load the main skill:

PASTE HERE:

```bash
hermes -s second-brain-os
```

## 5. Set up GitHub vault backup

Create a new private GitHub repository, for example:

```text
YOUR_USERNAME/Second-Brain
```

Then run:

PASTE HERE:

```bash
cd "$HOME/Documents/Second Brain"
git init
git branch -M main
git remote add origin git@github.com:YOUR_USERNAME/Second-Brain.git
git add .
git commit -m "Initial Second Brain OS vault"
git push -u origin main
```

If SSH is not configured, use HTTPS instead:

```bash
git remote add origin https://github.com/YOUR_USERNAME/Second-Brain.git
```

## 6. Set up Discord

Use `discord/discord-bot-setup.md`.

Summary:

1. Create a Discord application.
2. Add a bot.
3. Enable Message Content Intent.
4. Invite it with `bot` and `applications.commands` scopes.
5. Add the bot token to your Hermes env/config through `hermes gateway setup`.
6. Start the gateway.

PASTE HERE:

```bash
hermes gateway setup
hermes gateway install
hermes gateway start
hermes gateway status
```

In Discord, set the home channel if desired:

```text
/sethome
```

## 7. Verify

PASTE HERE:

```bash
./scripts/verify-install.sh "$HOME/Documents/Second Brain"
```

Then ask Hermes:

```text
Load the second-brain-os skill. Use tools to verify my vault path, then save a test thought to my Inbox.
```

## First useful prompts

```text
Save this thought to my Second Brain: ...
```

```text
Process my capture inbox and turn anything durable into project notes, concepts, or questions.
```

```text
Create a project note for ... and add the next three actions.
```

```text
Commit and push the safe vault changes to GitHub.
```

```text
What changed in my Second Brain today?
```
