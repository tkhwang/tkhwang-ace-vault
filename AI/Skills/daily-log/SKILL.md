---
name: daily-log
description: 'Append a timestamped line to today''s daily note. Use for "log this: …", "log:", "note for today".'
type: skill
updated: YYYY-MM-DD
---
# daily-log

## Purpose
Interstitial journaling: timestamped lines into today's daily note.

## Trigger phrases
- "log this: …", "log:", "note for today"

## Steps
1. Open today's daily note (create from template if missing).
2. Append `- HH:MM: <text>` under `## Log`.
3. Do not rewrite or reorder existing lines.

## Output
Today's daily note, `## Log` section.
