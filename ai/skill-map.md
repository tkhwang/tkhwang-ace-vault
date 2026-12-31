---
type: map
updated: YYYY-MM-DD
---
# Skill Map

> What skills exist, what each does, and when to use it. Each skill lives in
> `ai/skills/<name>/SKILL.md`. Skills are stored here, in the vault, not in any AI vendor's settings,
> so they travel with the vault.

| Skill | Use when | Folder |
|---|---|---|
| daily-brief | I ask for a morning brief, "what's today look like" | `ai/skills/daily-brief/` |
| daily-log | I say "log this" or want interstitial journaling into today's daily note | `ai/skills/daily-log/` |
| chronicler | I say "save this verbatim": dump the conversation into `ai/history/` | `ai/skills/chronicler/` |
| janitor | I ask for vault maintenance: orphan notes, missing frontmatter, dead links, inbox triage | `ai/skills/janitor/` |

## Obsidian skills (third-party)

Unmodified copies from [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills)
(commit `43d0e1f`, MIT, see `ai/skills/LICENSE-obsidian-skills.txt`). Don't edit them; replace the
folders to update. Where one conflicts with [[mi|MI]], MI wins.

| Skill | Use when | Folder |
|---|---|---|
| obsidian-markdown | writing or editing notes: wikilinks, embeds, callouts, properties | `ai/skills/obsidian-markdown/` |
| obsidian-bases | creating or editing `.base` files: views, filters, formulas | `ai/skills/obsidian-bases/` |
| json-canvas | creating or editing `.canvas` files: mind maps, flowcharts | `ai/skills/json-canvas/` |

## Adding a skill
1. Create `ai/skills/<name>/SKILL.md` with frontmatter `name` and `description` (the tool uses these
   to decide when the skill applies), then: purpose, trigger phrases, steps, output location.
2. Add a row above.
3. Skills should read, not rewrite. Output goes to `ai/history/` or the note I name.
