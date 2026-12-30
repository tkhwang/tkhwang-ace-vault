---
type: source
kind: links
---
# Vault design references

> Where this structure comes from, and related work worth reading. Only repositories on GitHub are
> linked; other material is named so you can find it.

## The model
The folder framework (ACE: Atlas, Calendar, Efforts) and the three-layer model for working with AI
(ideaverse, translation layer of maps and manuals, swappable AI tool) are Nick Milo's, from his
Linking Your Thinking work. The free *Ideaverse for Obsidian* vault (formerly the LYT Kit) is the
canonical ACE example and is worth opening alongside this one.

## Vaults that implement it with an AI agent
- [heyitsnoah/claudesidian](https://github.com/heyitsnoah/claudesidian): pre-configured folders, a
  `CLAUDE.md`, the AI as thinking partner. Closest in spirit to this template.
- [Pontare25/Munin-Template-Vault](https://github.com/Pontare25/Munin-Template-Vault): ACE plus
  Karpathy's LLM Wiki, daily-note-first capture, SOPs any agent can follow. A good example of "maps
  and manuals" as files.
- [paxsonloveschool-dotcom/obsidian-mind](https://github.com/paxsonloveschool-dotcom/obsidian-mind):
  engineer-oriented; Claude Code hooks inject goals and active projects at session start and a
  wrap-up command updates indexes. For when hand-maintaining the Vault Map gets old.
- [YishenTu/claudian](https://github.com/YishenTu/claudian): an Obsidian plugin that embeds the
  agent in the editor. A different approach; its `CLAUDE.md` is a decent example.

## The "AI maintains the wiki" idea
- [Karpathy's LLM Wiki gist](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f):
  short, and the origin of the pattern the repos above borrow. Philosophically different from Nick
  Milo: Karpathy has the LLM build the knowledge base; Milo keeps the human's ideas untouched and
  gives the AI maps. This template is Milo's version.
- [julianoczkowski/karpathy-llm-wiki](https://github.com/julianoczkowski/karpathy-llm-wiki): a
  step-by-step Obsidian plus Claude Code implementation with no infrastructure.

## The AI layer (worth cloning for offline use)
- [anthropics/claude-code](https://github.com/anthropics/claude-code): `CLAUDE.md`, the `@` import
  syntax, memory hierarchy, hooks.
- [anthropics/skills](https://github.com/anthropics/skills): the `SKILL.md` format that
  `AI/Skills/*/SKILL.md` follow.
- [obsidianmd/obsidian-help](https://github.com/obsidianmd/obsidian-help): the whole Obsidian help
  site as markdown.

## What this template adds
The split into `me` / `MI` / `Vault Map` / `Skill Map`, the tool-specific stub that only imports
them, and the `.claude/skills -> AI/Skills` symlink so the same skill files serve both Obsidian and
the agent. None of the repositories above do exactly that.
