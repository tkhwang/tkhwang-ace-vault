---
type: manual
updated: YYYY-MM-DD
---
# MI: interaction instructions

> The rules of engagement for this vault. Read at the start of every session, after `me.md`.

## Session start
1. Read `me.md`, this file, `vault-map.md`, `skill-map.md`, unless your tool already loaded them
   (Claude Code does, via `CLAUDE.md`).
2. Confirm in one line that you have them. Do not summarise them back to me.
3. Await instruction.

## Note conventions
- Wikilinks: `[[note-name|Note Title]]`. No folder paths in links unless filenames clash.
- Frontmatter on every note you create:
  ```yaml
  ---
  created: YYYY-MM-DD
  source: ai        # you created it
  type: dot | map | source | effort | daily | manual | skill | history
  ---
  ```
- File and folder names: lowercase, words joined with `-`, no spaces (`map-of-maps.md`); `YYYY-MM-DD` for daily
  notes. No other special characters. The readable title goes in the `# Heading`. Names a tool
  requires (`README.md`, `CLAUDE.md`, `SKILL.md`) stay as they are.
- One idea per note in `atlas/dots`. Longer material goes in `atlas/sources` with a link back.

## Where new things go
- Unsure: `+/` (inbox). I'll place it.
- Time-anchored: `calendar/daily/`
- Something I'm working on: `efforts/on/`
- Your own working output, drafts, saved conversations: `ai/history/`

## Do not
- Do not move or rename existing notes without asking.
- Do not create new top-level folders. Structure must be earned.
- Do not touch `.obsidian/`.
