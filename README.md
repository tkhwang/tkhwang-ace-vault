# tkhwang-ace-vault

A starter Obsidian vault built for working with an AI coding agent (Claude Code, or any tool that
can read a folder of markdown). It combines two ideas from Nick Milo's Linking Your Thinking work:

- **ACE folders** for the notes themselves: **Atlas** (knowledge), **Calendar** (time),
  **Efforts** (action), plus `+` as an inbox and `x` for support files.
- **A three-layer model for AI**: your notes (the *ideaverse*) stay private and unchanged; a
  *translation layer* of plain-markdown "maps and manuals" tells any AI how to work with you; the
  *AI tool* itself is the outer, swappable layer.

The result is a vault where the AI reads a handful of small files at the start of every session,
knows where things live, follows your rules, and can be replaced with a different tool without
touching a single note.

This repo contains **structure only**: folders, templates, the translation-layer manuals with
placeholders, four example skills, and a manual describing how it's meant to be used. There are no
notes in it. Start at `x/How This Vault Works.md`.

Based on [ptheta/vault-template](https://github.com/ptheta/vault-template) (MIT), imported unmodified
in the first commit; everything after that commit is specific to this repo.

## Template and personal vault

This repo is public and holds only the template. Keep your own notes in a separate **private** repo
that tracks this one as `upstream`:

```sh
git clone https://github.com/tkhwang/tkhwang-ace-vault.git my-vault
cd my-vault
git remote rename origin upstream
git remote set-url --push upstream DISABLED   # never push notes to the public repo
git remote add origin <your-private-repo-url>
git push -u origin main
```

Pull in template updates with:

```sh
git fetch upstream
git merge upstream/main
```

Changes flow one way, template to personal vault. Plugin settings (`.obsidian/plugins/*/data.json`)
are ignored by git because they can hold API tokens, so set plugins up again on each device.

## Layout

```
.
├── CLAUDE.md            tool-specific stub (Claude Code): imports AI/*, adds a few tool notes
├── Home.md              top-level map
├── +/                   inbox
├── Atlas/               knowledge
│   ├── Maps/            maps of content (MOCs); Map of Maps.md is the index
│   ├── Sources/         other people's material: books, articles, videos
│   └── Dots/            your own atomic ideas
├── Calendar/            time
│   ├── Daily/           one note per day (or week/month: see the manual)
│   └── Journal/         private reflection; AI is told not to read it
├── Efforts/             action, sorted by temperature
│   ├── Efforts.md       overview
│   ├── Now.md           the short cross-effort todo list
│   └── On/ Simmering/ Sleeping/ Areas/
├── AI/                  translation layer, provider-agnostic
│   ├── me.md            who you are and how AI should work with you
│   ├── MI.md            interaction rules: conventions, where things go, do-nots
│   ├── Vault Map.md     folder -> contents -> when to read it
│   ├── Skill Map.md     index of AI/Skills
│   ├── Skills/          one folder per skill, SKILL.md each
│   └── History/         where AI-generated output lands
├── x/                   extras
│   ├── How This Vault Works.md
│   ├── Templates/       Daily, Monthly, Dot, Source, Map, Effort
│   └── Attachments/
├── .claude/skills -> ../AI/Skills   (symlink, so skills are slash commands in Claude Code)
└── .obsidian/           minimal config: daily notes, templates, inbox as new-note folder
```

## Adopting it

1. Set up a private copy as above, open the folder as a vault in Obsidian.
2. Fill in `AI/me.md`. It has prompts. This is the file that matters most; everything else is
   generic until it's done.
3. Read `AI/MI.md` and change any rule you disagree with.
4. Point your AI tool at the vault root. Claude Code picks up `CLAUDE.md` automatically and, through
   the `@` imports in it, the four `AI/` files. For another tool, write its equivalent stub; nothing
   else changes.
5. Start capturing into `+/` and today's daily note. Don't add folders until the existing ones hurt.

The `.claude/skills` symlink needs a filesystem that supports symlinks. On Windows, delete it and
copy `AI/Skills` to `.claude/skills` instead, or configure the skills path in your tool.

## Credits

This repo starts from [ptheta/vault-template](https://github.com/ptheta/vault-template).

The folder framework and the three-layer model are Nick Milo's (Linking Your Thinking; the free
*Ideaverse for Obsidian* vault is the canonical ACE example). The `SKILL.md` format follows
[anthropics/skills](https://github.com/anthropics/skills). `Atlas/Sources/Vault design references.md`
lists related repositories.

## Licence

[MIT](LICENSE). Attribution to the sources above is appreciated.
