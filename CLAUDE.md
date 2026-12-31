# Claude Code stub

This is the only tool-specific file in the vault. Everything provider-agnostic lives in `ai/` and is
pulled in below; another AI tool pointed at this vault gets its own stub that does the same.

## Translation layer (loaded automatically)

@ai/me.md
@ai/mi.md
@ai/vault-map.md
@ai/skill-map.md

## Claude Code specifics

- **Skills**: `.claude/skills` is a symlink to `ai/skills`, so each `ai/skills/<name>/SKILL.md` is
  also a slash command here. Edit the skill in `ai/skills/`, never a copy.
- **Git**: if the vault is a git repo, don't commit unless asked. Being asked to commit is not being
  asked to push: ask separately before every push. `.obsidian/` churns on its own; fold it into
  whatever else is pending rather than making separate "Obsidian defaults" commits.
- **Working directory**: sessions usually start at the vault root. If it has moved, use absolute
  paths under the vault rather than relative ones.
- **Obsidian is often open** while you work. Editing notes on disk is fine, it picks changes up, but
  don't touch `.obsidian/` and don't rename or move notes without asking (see `mi.md`).
