# Discord Capture Runbook

Discord is a fast input surface. The vault is durable memory.

## Recommended flow

User message in Discord:

```text
Hermes, save this thought to my Second Brain: ...
```

Hermes should:

1. Resolve the vault path.
2. Append the raw thought to [[Discord Inbox]] or [[Capture Inbox]].
3. Include timestamp and source if available.
4. Reply with the changed file path.

For stronger processing:

```text
Hermes, process my Discord Inbox.
```

Hermes should:

1. Read the inbox.
2. Classify each item as project / source / concept / question / discard.
3. Create or update notes.
4. Update [[Database Log]] if structure changed.
5. Leave a short processing note in the inbox or move completed items to a processed section.
