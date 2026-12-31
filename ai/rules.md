---
type: manual
updated: YYYY-MM-DD
---
# Rules

> How to work in this vault and where things are. Read at the start of every session, after `me.md`.
> Update it when the shape of the vault changes.

## Session start
1. Read `me.md` and this file, unless your tool already loaded them (Claude Code does, via
   `CLAUDE.md`).
2. Confirm in one line that you have them. Do not summarise them back to me.
3. Await instruction.

## Where things are

You may read every note in this vault; nothing is hidden from you. *Read when* is there to save time,
not to restrict access.

| Folder | Holds | Read when |
|---|---|---|
| `+/` | Inbox, unprocessed captures | asked to process the inbox |
| `atlas/*.md` | Maps of Content (MOCs), navigation notes | orienting on a topic |
| `atlas/dots/` | My atomic ideas, in my words | asked what I think about X |
| `atlas/sources/` | Other people's material: books, articles, videos, highlights | asked about something I read or watched |
| `calendar/daily/` | Daily notes, `YYYY-MM-DD.md` | asked about a date, or for a daily brief or log |
| `efforts/on/` | Active efforts, including ongoing responsibilities with no end date | asked what I'm working on |
| `efforts/simmering/` | Paused, still warm | asked about the backlog or what's next |
| `efforts/sleeping/` | Parked indefinitely | rarely |
| `ai/skills/` | One folder per skill | a request matches a skill |
| `ai/history/` | Your saved output and conversations | resuming previous AI work |
| `x/how-this-vault-works.md` | Human-facing manual for the whole system | asked how the vault is meant to work |
| `x/templates/` | Note templates | creating a note of a given type |
| `x/attachments/` | Images, PDFs | only when a note links to one |

Entry points:
- [[home|Home]]: top-level map
- [[now|Now]]: the short cross-effort todo list; read when asked what's next or what matters now
- [[efforts|Efforts]]: overview of all efforts by temperature
- [[map-of-maps|Map of Maps]]: index of all MOCs
- [[vault-design-references|Vault design references]]: where this structure came from; read when asked
  to replicate or explain the setup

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
- Your own working output, drafts, saved conversations: `ai/history/`, unless I say otherwise

## Skills
- Each skill is `ai/skills/<name>/SKILL.md`. Its frontmatter `description` says when to use it. If
  your tool doesn't load skills by itself, read those descriptions and follow the one that fits.
- To add one, create that file with frontmatter `name` and `description`, then: purpose, trigger
  phrases, steps, output location.
- Skills should read, not rewrite. Output goes to `ai/history/` or the note I name.
- `obsidian-markdown`, `obsidian-bases` and `json-canvas` are unmodified copies from
  [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills) (commit `43d0e1f`, MIT,
  see `ai/skills/LICENSE-obsidian-skills.txt`). Don't edit them; replace the folders to update. Where
  one conflicts with this file, this file wins.

## Do not
- Do not move or rename existing notes without asking.
- Do not create new top-level folders. Structure must be earned.
- Do not touch `.obsidian/`.
