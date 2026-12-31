<p align="center">English | <a href="./README.ko.md">한국어</a></p>

<p align="center">
  <img src="./x/attachments/readme-hero-en.svg" width="100%" alt="tkhwang-ace-vault, an Obsidian vault template for working with AI: links saved in Todoist are imported into the + inbox of the Obsidian vault, then sorted into Atlas (knowledge), Calendar (time) and Efforts (action). The AI folder holds the rules an AI agent follows.">
</p>

<p align="center">
  An Obsidian vault template for working with an AI agent.<br>
  It comes with a folder structure, note templates and rules for the AI.
</p>

## TL;DR

1. Get this repo and open it in Obsidian with **Open folder as vault**.
2. Describe yourself in `ai/me.md`.
3. Collect new notes in `+` and sort them later.
4. (Optional) Use the [Knowledge Flow plugin](#knowledge-flow-sync-optional) to bring links saved in Todoist into `+`.

## Setup

### 1. Create your vault

This repo is a public template, so keep your own notes in a **separate repo**. The script creates and connects it for you. Run it either way:

**Without cloning first**: the script clones the template into the folder you choose.

```sh
bash -c "$(curl -fsSL https://raw.githubusercontent.com/tkhwang/tkhwang-ace-vault/main/x/setup.sh)"
```

**From a clone you already have**: the script can also rename or move the folder.

```sh
git clone https://github.com/tkhwang/tkhwang-ace-vault.git my-vault
cd my-vault
./x/setup.sh
```

You need to be logged in to the [GitHub CLI](https://cli.github.com) (`gh`). The script asks for a repo name, visibility and folder, then shows a summary before changing anything. Press Enter to accept each default: a **private** repo, in a folder with the same name as the repo. If you choose public, anyone can read all your notes.

Without `gh`, create an empty repo yourself and run `./x/setup.sh <repo-url>`, or add `setup <repo-url>` to the end of the `bash -c` command.

The template stays connected as `upstream`, with push disabled so your notes can't end up in the template repo.

If you clone your vault again, for example on another computer, `upstream` is missing because Git doesn't store remotes in the repo. Run `./x/setup.sh` in that folder to reconnect it.

### 2. Open it in Obsidian

Choose **Open folder as vault** and select your vault folder. The new-note location (`+`), daily notes, templates and attachment folder are already configured.

Open `home.md` first: it links to the main notes. Day to day, start from today's daily note; to open it automatically, turn on **Settings → Daily notes → Open daily note on startup**. Pin or bookmark `home.md` to keep it within reach.

### 3. Connect your AI

Fill in the `[ ]` prompts in `ai/me.md`, then run Claude Code in the vault folder. `CLAUDE.md` loads the rules in `ai/` automatically.

**Assume AI can read every note in the vault.** No folder is hidden from it, so keep anything you don't want AI to see outside the vault.

For another AI tool, have it read `me.md` and `rules.md` in `ai/`.

## Folders

| Folder | Purpose |
|---|---|
| `+` | Inbox: notes you haven't sorted yet |
| `atlas` | Knowledge: your ideas, sources you've read, topic maps |
| `calendar` | Time: daily notes |
| `efforts` | Action: work in progress or on hold |
| `ai` | What the AI should know: about you, rules, skills |
| `x` | Templates, attachments, the manual |

See [How This Vault Works](<x/how-this-vault-works.md>) for the full manual.

## AI skills

Skills live in `ai/skills`. Claude Code picks them up automatically: just ask, or type a slash command such as `/daily-brief`.

| Skill | What it does |
|---|---|
| `daily-brief` | Morning brief from today's note, active efforts and unfinished tasks |
| `daily-log` | Adds a timestamped line to today's daily note |
| `chronicler` | Saves the conversation word for word to `ai/history` |
| `janitor` | Reports missing frontmatter, dead links, orphan notes and inbox items to sort |
| `obsidian-markdown` | Writes notes with wikilinks, embeds, callouts and properties |
| `obsidian-bases` | Creates and edits Bases (`.base`) |
| `json-canvas` | Creates and edits Canvas files (`.canvas`) |

The last three are copied from [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills). That repo has four more, left out because they need extra setup. To add one, copy its folder from [`plugins/obsidian/skills`](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills) into `ai/skills`:

- `obsidian-cli`: controls the running Obsidian app
- `obsidian-headless`: runs Obsidian Sync and Publish without the app (subscription required)
- `defuddle`: extracts clean Markdown from web pages
- `knap`: turns JSON or CSV data into notes with a template

## Knowledge Flow sync (optional)

[knowledge-flow](https://github.com/tkhwang/knowledge-flow) is a plugin that turns links saved in your Todoist Inbox into Obsidian notes. Share a paper, video or article to Todoist from your phone, and each task becomes a note in `+`.

- It **only reads** Todoist. It never completes or edits your tasks.
- It skips tasks without a link and projects other than the Inbox.
- It imports when Obsidian opens, then every 5 minutes while it stays open.
- It uses a built-in template until you set one. In the plugin settings, set **Template** to `x/templates/source.md` (case-sensitive) before you add the API token: imports can start once the token is set, and notes already imported are not rewritten.

**Install** (desktop only; requires Obsidian 1.11.4 or later, Node.js and pnpm)

```sh
git clone https://github.com/tkhwang/knowledge-flow.git
cd knowledge-flow
pnpm install
pnpm local <path-to-my-vault>
```

1. Reopen Obsidian and enable **Knowledge Flow** under **Settings → Community plugins**.
2. Add your Todoist API token in the plugin settings. You can find it in Todoist under **Settings → Integrations → Developer**.
3. To import right away, run **Knowledge Flow: Import now** from the command palette.

The default note folder (`+`) already matches this vault. If you sync the vault across computers, enable the plugin on only one of them to avoid duplicates.

## Getting template updates

```sh
git fetch upstream
git merge upstream/main
```

### Vaults that still have `ai/mi.md`

The folders and AI files were simplified. After the merge:

1. Move your own notes from `efforts/areas/` to `efforts/on/` or `efforts/simmering/`, and from `atlas/maps/` to `atlas/`.
2. `ai/mi.md`, `ai/vault-map.md` and `ai/skill-map.md` are now one file, `ai/rules.md`. If you edited them, Git may report conflicts: copy your rules to `ai/rules.md` and your *Current focus* to `efforts/now.md`, then remove the old files with `git rm`. If Git flags a map note it already moved to `atlas/`, just `git add` it.
3. `calendar/journal/` is no longer off limits to AI. **Before your next AI session**, move entries you don't want it to read out of the vault, and the rest to `calendar/daily/` or wherever they fit.
4. Point links to the old files at the new one, then review and commit:

```sh
git ls-files -z '*.md' | xargs -0 perl -pi -e 's/\[\[(mi|skill-map|vault-map)(?=[]|#])/[[rules/gi'
```

### Vaults created before the lowercase rename

Files and folders used to have names like `AI/Vault Map.md`. If your vault still has an `AI/Vault Map.md`, do this once instead of the plain merge above. Otherwise your own notes stay in the old folders, where the AI and Obsidian settings no longer look.

1. Commit or back up everything and close Obsidian.
2. Rename the folders and template notes first, then merge. Your notes move along.

```sh
for old in AI/{History,Skills} Atlas/{Dots,Maps,Sources} Calendar/{Daily,Journal} \
  Efforts/{Areas,On,Simmering,Sleeping} x/{Attachments,Templates} AI Atlas Calendar Efforts \
  ai/{MI,"Skill Map","Vault Map"}.md atlas/maps/{"Map of Maps",Repos}.md \
  "atlas/sources/Vault design references.md" calendar/journal/Journal.md efforts/{Efforts,Now}.md \
  x/templates/{Daily,Dot,Effort,Map,Monthly,Source}.md "x/How This Vault Works.md" Home.md; do
  new="$(dirname "$old")/$(basename "$old" | tr '[:upper:] ' '[:lower:]-')"
  git mv "$old" "$old-tmp" && git mv "$old-tmp" "$new"
done
git mv atlas/maps/*.md atlas/
git commit -m "Rename to lowercase"

git fetch upstream
git merge -X find-renames=30% upstream/main
```

3. Git will report conflicts for `ai/mi.md`, `ai/vault-map.md` and `ai/skill-map.md`, even if you never edited them. Resolve them with the steps in the section above. `calendar/journal/journal.md` conflicts too: remove it with `git rm`. For any other conflict, you edited a line the template also changed. Keep your text with the new lowercase paths, then commit.
4. Update links in your own notes to template notes whose names had spaces. Then run the link command from the section above (again, if you already did), review the change and commit it.

```sh
git ls-files -z '*.md' | xargs -0 perl -pi -e 's/\[\[(Map of Maps|Skill Map|Vault Map|Vault design references|How This Vault Works)(?=([]|#]))/my ($t, $n) = ($1, $2); (my $s = lc $t) =~ tr{ }{-}; "[[$s" . ($n eq "]" ? "|$t" : "")/ge'
```

Your own notes keep their file names; renaming them is optional.

## Credits and license

Started from [ptheta/vault-template](https://github.com/ptheta/vault-template). The ACE folders and the three-layer AI model come from Nick Milo's Linking Your Thinking. The bundled Obsidian skills come from [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills) ([MIT](ai/skills/LICENSE-obsidian-skills.txt)). Licensed under [MIT](LICENSE).
