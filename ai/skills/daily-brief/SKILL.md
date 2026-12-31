---
name: daily-brief
description: 'Short morning orientation from the vault: today''s note, active efforts, unfinished tasks. Use for "daily brief", "what''s today look like".'
type: skill
updated: YYYY-MM-DD
---
# daily-brief

## Purpose
Give me a short morning orientation from the vault.

## Trigger phrases
- "daily brief", "what's today look like", "morning brief"

## Steps
1. Read today's note in `calendar/daily/` if it exists; otherwise create it from `x/templates/daily.md`.
2. Read `efforts/on/` and list each active effort and its most recent line of progress.
3. Check yesterday's daily note for unfinished `- [ ]` tasks.
4. Produce a brief: 3–5 bullets max. No preamble.

## Output
Append under `## Brief` in today's daily note.
