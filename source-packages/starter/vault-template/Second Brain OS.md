# Second Brain OS

This vault is a personal operating system for thinking, remembering, building, and reviewing.

## Core rule

Chats are working memory. Files are durable memory.

If something should matter tomorrow, put it in the vault.

## Operating loop

1. Capture raw material in [[Capture Inbox]] or [[Discord Inbox]].
2. Preserve external sources in [[Source Queue]] or source notes.
3. Convert useful material into:
   - project notes
   - concepts
   - mechanisms
   - questions
   - bridge notes
   - review items
4. Update indexes and logs.
5. Commit safe changes to Git.
6. Review regularly.

## Folder roles

- `Inbox/` — unsorted thoughts and Discord captures.
- `Sources/` — articles, videos, books, repos, PDFs, and provenance.
- `Knowledge/Concepts/` — reusable ideas.
- `Knowledge/Mechanisms/` — cause/effect patterns and how things work.
- `Knowledge/Questions/` — open questions worth revisiting.
- `Knowledge/Bridge Notes/` — connections between domains or projects.
- `Projects/` — active outcomes with next actions.
- `Areas/` — ongoing life/work domains.
- `Reviews/` — daily/weekly review logs.
- `System/` — operating notes, agent instructions, Git runbooks, and change logs.

## Agent contract

Hermes should:

- Use the vault as durable truth.
- Avoid inventing personal facts.
- Mark assumptions clearly.
- Update [[Database Log]] after structural changes.
- Verify files before claiming success.
- Ask before destructive cleanup or broad reorganizations.
- Never store secrets, API keys, Discord tokens, or passwords in the vault.
