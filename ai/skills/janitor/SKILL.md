---
name: janitor
description: 'Vault health report: missing frontmatter, dead links, orphans, inbox triage, stale efforts. Report only; fix on approval.'
type: skill
updated: YYYY-MM-DD
---
# janitor

## Purpose
Keep the vault healthy without changing my ideas.

## Trigger phrases
- "janitor", "tidy the vault", "vault health check", "triage inbox"

## Steps
1. Report (do not fix) notes missing frontmatter, dead wikilinks, orphan notes with no inbound links.
   Skip `ai/skills/`: skill files contain example links and use their own frontmatter.
2. For each note in `+/`, suggest a destination folder and a one-line reason.
3. Flag anything in `efforts/on/` untouched for 30+ days as a candidate for `simmering`.
4. Only make changes I approve.

## Output
A report in chat, or `ai/history/YYYY-MM-DD-janitor.md` if asked to save it.
