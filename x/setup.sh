#!/usr/bin/env bash
# Turns a fresh clone of the public template into your own vault:
#   upstream = the template (fetch only), origin = your repo.
#
#   ./x/setup.sh          create a GitHub repo; asks for its name and visibility (needs gh)
#   ./x/setup.sh <url>    use an empty repo you already created
set -euo pipefail

die() { echo "Error: $*" >&2; exit 1; }
is_template() {
  case "$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')" in
    *[:/]tkhwang/tkhwang-ace-vault|*[:/]tkhwang/tkhwang-ace-vault.git|*[:/]tkhwang/tkhwang-ace-vault/) return 0 ;;
    *) return 1 ;;
  esac
}
remote_url() { git config --get "remote.$1.url" || true; }

[ $# -le 1 ] || die "usage: ./x/setup.sh [repo-url]"
url="${1:-}"
case "$url" in -*) die "usage: ./x/setup.sh [repo-url]" ;; esac

cd "$(dirname "$0")/.."
[ -d .git ] || die "run this in a normal clone of the template, not a worktree or a ZIP download."
[ "$(git symbolic-ref --short HEAD 2>/dev/null)" = main ] || die "switch to the main branch first."

origin="$(remote_url origin)"
upstream="$(remote_url upstream)"
if [ -n "$origin" ] && ! is_template "$origin"; then
  die "origin is already set to $origin. Nothing was changed."
fi
if [ -n "$origin" ] && [ -n "$upstream" ]; then
  die "origin is the template, but an upstream remote also exists. Nothing was changed."
fi
is_template "${origin:-$upstream}" || die "this is not a clone of the template."

visibility=""
if [ -n "$url" ]; then
  is_template "$url" && die "that is the template itself, not your own repo."
  if command -v gh >/dev/null 2>&1; then
    visibility="$(gh repo view "$url" --json visibility --jq .visibility 2>/dev/null | tr '[:upper:]' '[:lower:]' || true)"
  fi
  echo "Push this vault to: $url"
else
  command -v gh >/dev/null 2>&1 || die "gh is not installed. Create an empty repo and run: ./x/setup.sh <url>"
  gh auth status >/dev/null 2>&1 || die "gh is not logged in. Run: gh auth login"

  default="$(basename "$PWD")"
  read -r -p "Repo name [$default]: " name || die "no input. Nothing was changed."
  name="${name:-$default}"
  [[ "$name" =~ ^([A-Za-z0-9-]+/)?[A-Za-z0-9._-]+$ ]] || die "invalid repo name: $name"
  ! gh repo view --json name -- "$name" >/dev/null 2>&1 || die "repo '$name' already exists. Nothing was changed."

  read -r -p "Visibility, private or public [private]: " visibility || die "no input. Nothing was changed."
  case "$visibility" in
    ""|private) visibility=private ;;
    public) ;;
    *) die "answer private or public. Nothing was changed." ;;
  esac
  echo "Create a $visibility GitHub repo named '$name' and push this vault to it."
fi
if [ "$visibility" = public ]; then
  echo "WARNING: this repo is public. Anyone can read every note you push to it."
fi
echo "Folder: $PWD"
read -r -p "Continue? [y/N] " answer || answer=""
case "$answer" in y|Y|yes) ;; *) echo "Cancelled. Nothing was changed."; exit 1 ;; esac

[ -z "$origin" ] || git remote rename origin upstream
git remote set-url --push upstream DISABLED # never push notes to the public repo

if [ -n "$url" ]; then
  git remote add origin "$url"
else
  gh repo create "--$visibility" --source=. --remote=origin -- "$name"
fi
git push -u origin main || die "push failed. Fix the cause, then run: git push -u origin main"

echo "Done. Open this folder in Obsidian with 'Open folder as vault'."
