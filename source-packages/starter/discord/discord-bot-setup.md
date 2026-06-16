# Discord Bot Setup for Hermes

Use your own Discord application and bot. Do not reuse someone else's token.

## 1. Create the bot

1. Go to Discord Developer Portal.
2. New Application.
3. Open Bot tab.
4. Add Bot.
5. Copy the bot token only when ready to paste it into Hermes setup.

## 2. Enable intent

Developer Portal → Bot → Privileged Gateway Intents:

- Enable Message Content Intent.

## 3. Invite the bot

OAuth2 → URL Generator:

Scopes:

- `bot`
- `applications.commands`

Useful permissions:

- Send Messages
- Read Message History
- Use Slash Commands
- Attach Files, optional

Open the generated URL and invite the bot to your server.

## 4. Configure Hermes gateway

PASTE HERE:

```bash
hermes gateway setup
hermes gateway install
hermes gateway start
hermes gateway status
```

## 5. Common problems

- A normal Discord server invite does not install the bot.
- The OAuth2 bot invite URL is required.
- Message Content Intent is required for normal messages.
- If the bot ignores you, check `DISCORD_ALLOWED_USERS` uses your numeric Discord user ID.
- After changing config, restart the gateway.

PASTE HERE:

```bash
hermes gateway restart
hermes gateway status
```
