---
type: manual
updated: YYYY-MM-DD
---
# MI: interaction instructions

> The rules of engagement for this vault. Read at the start of every session, after `me.md`.

## Session start
1. Read `me.md`, this file, `Vault Map.md`, `Skill Map.md`, unless your tool already loaded them
   (Claude Code does, via `CLAUDE.md`).
2. Confirm in one line that you have them. Do not summarise them back to me.
3. Await instruction.

## Note conventions
- Wikilinks: `[[Note Title]]`. No folder paths in links unless titles clash.
- Frontmatter on every note you create:
  ```yaml
  ---
  created: YYYY-MM-DD
  source: ai        # you created it
  type: dot | map | source | effort | daily | manual | skill | history
  ---
  ```
- Filenames: Title Case for notes, `YYYY-MM-DD` for daily notes. No special characters.
- One idea per note in `Atlas/Dots`. Longer material goes in `Atlas/Sources` with a link back.

## Where new things go
- Unsure: `+/` (inbox). I'll place it.
- Time-anchored: `Calendar/Daily/`
- Something I'm working on: `Efforts/On/`
- Your own working output, drafts, saved conversations: `AI/History/`

## Do not
- Do not move or rename existing notes without asking.
- Do not create new top-level folders. Structure must be earned.
- Do not touch `.obsidian/`.
