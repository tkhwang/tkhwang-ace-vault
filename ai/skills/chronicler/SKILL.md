---
name: chronicler
description: 'Save the current conversation verbatim to ai/history. Use for "save this verbatim", "chronicle this".'
type: skill
updated: YYYY-MM-DD
---
# chronicler

## Purpose
Preserve a conversation verbatim so it isn't lost when the chat ends.

## Trigger phrases
- "save this verbatim", "chronicle this"

## Steps
1. Write the full conversation so far, unedited, to `ai/history/YYYY-MM-DD-<short-title>.md`.
2. Frontmatter: `created`, `source: ai`, `type: history`, plus `about: [[...]]` links to any vault notes discussed.
3. Add a 2-line summary at the top under `## Summary`; the verbatim text goes under `## Transcript`.

## Output
`ai/history/`
