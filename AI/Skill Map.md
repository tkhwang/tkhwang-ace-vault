---
type: map
updated: YYYY-MM-DD
---
# Skill Map

> What skills exist, what each does, and when to use it. Each skill lives in
> `AI/Skills/<name>/SKILL.md`. Skills are stored here, in the vault, not in any AI vendor's settings,
> so they travel with the vault.

| Skill | Use when | Folder |
|---|---|---|
| daily-brief | I ask for a morning brief, "what's today look like" | `AI/Skills/daily-brief/` |
| daily-log | I say "log this" or want interstitial journaling into today's daily note | `AI/Skills/daily-log/` |
| chronicler | I say "save this verbatim": dump the conversation into `AI/History/` | `AI/Skills/chronicler/` |
| janitor | I ask for vault maintenance: orphan notes, missing frontmatter, dead links, inbox triage | `AI/Skills/janitor/` |

## Adding a skill
1. Create `AI/Skills/<name>/SKILL.md` with frontmatter `name` and `description` (the tool uses these
   to decide when the skill applies), then: purpose, trigger phrases, steps, output location.
2. Add a row above.
3. Skills should read, not rewrite. Output goes to `AI/History/` or the note I name.
