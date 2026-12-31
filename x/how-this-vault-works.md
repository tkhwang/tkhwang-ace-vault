---
type: manual
---
# How This Vault Works

> The operating manual. Read once when starting, again whenever the vault feels messy.

## 1. The idea in one paragraph

This vault follows Nick Milo's **ACE** framework for organising notes and his **three-layer model**
for working with AI. Notes are sorted by *headspace* (knowledge, time, or action) rather than by
topic, so you never have to decide "which subject folder does this belong in?". Linking, not
filing, is how ideas get related. A separate `ai/` folder tells any AI tool how to work with you,
so the tool is swappable and your notes are never dependent on it.

## 2. The folders

Five top-level folders. `+` sorts to the top, `x` to the bottom; ACE sits in the middle.

| Folder | Headspace | Ask yourself | What lives here |
|---|---|---|---|
| `+` | inbox | | Anything new that hasn't been placed yet |
| `atlas` | **knowledge** | *Where would you like to go?* | Ideas (`dots`), other people's material (`sources`), navigation (`maps`) |
| `calendar` | **time** | *What's on your mind?* | Daily notes, journal |
| `efforts` | **action** | *What can you work on?* | Things you're doing, sorted by temperature |
| `ai` | interface | | Maps and manuals for AI; AI-generated output |
| `x` | extras | | Templates, attachments, this manual |

### Atlas
- **`dots/`**: one idea per note, in your own words. These are the valuable bit. Short is fine.
- **`sources/`**: a note per book, article, video or podcast. Summary, highlights, and a *My take*
  section that links out to Dots as they form.
- **`maps/`**: Maps of Content (MOCs). A MOC is a note whose only job is to link and annotate
  related notes. [[map-of-maps|Map of Maps]] indexes them. [[repos|Repos]] is a ready-made one for code repositories.

### Calendar
- **`daily/`**: one note per day, `YYYY-MM-DD.md`, from the Daily template. Sections: Brief, Log,
  Tasks, Reflection. This is where interstitial notes, meeting jottings and quick captures go during
  the day.
- **`journal/`**: private, longer reflection. AI is told not to read it.
- **Granularity is yours.** Daily notes are the default, but a page per week or per month works just
  as well; `calendar` only cares that notes are organised by time. The Periodic Notes community
  plugin handles any mix: point each granularity at its own folder (`calendar/monthly`, format
  `YYYY-MM`, template `x/templates/monthly`) and it replaces the core Daily Notes plugin. If the
  month page is your unit of capture, its *Tasks* section is the "today" tier of the todo list below,
  and the `daily-log` / `daily-brief` skills should append under today's `### YYYY-MM-DD` heading in
  the month page instead of opening a daily note; that is a one-line change in each `SKILL.md`.

### Efforts
"Efforts" not "projects", because some never finish. Sort by **temperature**, not category:
- **`on/`**: actively working on it
- **`simmering/`**: paused but you'll return
- **`sleeping/`**: parked; fine to forget
- **`areas/`**: ongoing responsibilities with no finish line

Moving a file between these folders *is* the status change. [[efforts|Efforts]] gives the overview.

**Todo lists, three tiers.** Today's tasks: the daily note's *Tasks* section, rolled forward if
undone. Next actions on a project: the *Next action* checklist in that effort's note. The short
cross-cutting list of what's next: [[now|Now]]. An item lives in exactly one of those.

## 3. Daily rhythm

**Capture.** Don't think about where it goes. New notes default to `+`. Quick thoughts go in today's
daily note under *Log*.

**Place.** A few times a week, empty `+`. For each note ask: is this an idea (`atlas/dots`),
something I read (`atlas/sources`), something to do (`efforts/on`), or just a moment (leave it in
the daily note, delete the file)? Add at least one link before you move it.

**Link.** When you write a Dot, link it to one or two others. When a Source gives you an idea, spin
it out as a Dot and link back. When a cluster of about ten notes forms around a topic, make a MOC in
`atlas/maps` and add it to [[map-of-maps|Map of Maps]].

**Review.** Weekly, open [[efforts|Efforts]] and [[now|Now]]; move things between On, Simmering and Sleeping.
Prune the *Current focus* section of [[vault-map|Vault Map]] so the AI knows what matters this week.

## 4. Working with AI: the three layers

```
┌──────────────────────────────────────────────┐
│  AI layer      the tool (any agent)          │  swappable
├──────────────────────────────────────────────┤
│  Translation   ai/  me · MI · Vault Map ·    │  yours, portable
│  layer         Skill Map · Skills            │
├──────────────────────────────────────────────┤
│  Ideaverse     Atlas · Calendar · Efforts    │  private, unchanged
└──────────────────────────────────────────────┘
```

- **Ideaverse**: your notes. Nothing about the AI setup lives in here.
- **Translation layer** (`ai/`): plain-markdown instructions any model can read.
  - [[me]]: who you are and how you want AI to work with you
  - [[mi|MI]]: the rules; session start, frontmatter, naming, where things go, what not to touch
  - [[vault-map|Vault Map]]: folder to contents to when-to-read-it, plus *Current focus*
  - [[skill-map|Skill Map]]: index of `ai/skills/*/SKILL.md`, each a repeatable procedure
  - `ai/history/`: where AI output lands, so it never mixes with your own words
- **AI layer**: the tool. `CLAUDE.md` at the root is the *only* vendor-specific file: it imports the
  four `ai/` files with `@` lines and adds a few tool notes. `.claude/skills` is a symlink to
  `ai/skills`, so the same `SKILL.md` files are slash commands in Claude Code. To use a different
  tool, write its equivalent stub; nothing else changes.

**Every AI session starts the same way:** the tool has `me`, `MI`, `Vault Map` and `Skill Map`
loaded, confirms, and waits. Claude Code gets them automatically from `CLAUDE.md`; other tools are
told to read them. Anything the AI creates carries `source: ai` in its frontmatter so you can find or
delete it in one search.

## 5. Conventions

- **Links:** `[[note-name|Title]]`, no folder paths unless two filenames clash.
- **File and folder names:** lowercase, words joined with `-`, no spaces (`map-of-maps.md`); `YYYY-MM-DD` for
  dates; no other special characters. The readable title goes in the `# Heading`. Names a tool
  requires (`README.md`, `CLAUDE.md`, `SKILL.md`) stay as they are.
- **Frontmatter:** every note has `created` and `type` (`dot | map | source | effort | daily | manual
  | skill | history`). AI-made notes add `source: ai`.
- **Templates:** `x/templates/`: Daily, Monthly, Dot, Source, Map, Effort. Insert with the Templates command.
- **Attachments:** land in `x/attachments/` automatically.

## 6. Rules for growing it

1. **Structure must be earned.** Don't add a folder until the existing one is painful. No new
   top-level folders.
2. **Links before folders.** If you're tempted to make a subfolder, make a MOC instead.
3. **Your words stay yours.** AI proposes edits to Dots; it doesn't make them.
4. **Keep root small.** `home`, `CLAUDE.md`, `README`, and that's it.
5. **When in doubt, `+`.** Placing later is cheap; deciding now is expensive.

## Sources
See [[vault-design-references|Vault design references]].
