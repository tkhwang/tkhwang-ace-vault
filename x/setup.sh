#!/usr/bin/env bash
# Creates your own vault from the public template:
#   upstream = the template (fetch only), origin = your repo.
#
# Inside a clone of the template (can also rename or move the folder):
#   ./x/setup.sh          create a GitHub repo; asks for its name and visibility (needs gh)
#   ./x/setup.sh <url>    use an empty repo you already created
#
# Inside a new clone of your own vault (e.g. on another computer):
#   ./x/setup.sh          reconnect the template as upstream; nothing else changes
#
# Without a clone (clones the template into the folder you choose):
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/tkhwang/tkhwang-ace-vault/main/x/setup.sh)" setup [url]
set -euo pipefail

TEMPLATE_URL="https://github.com/tkhwang/tkhwang-ace-vault.git"

info() { echo "[*] $*"; }
good() { echo "[+] $*"; }
bad() { echo "[-] $*" >&2; }
die() { bad "Error: $*"; exit 1; }
ask() { # ask <variable> <prompt>
  read -r -p "[*] $2: " "$1" || { echo; die "no input. Nothing was changed."; }
}
is_template() {
  case "$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')" in
    *[:/]tkhwang/tkhwang-ace-vault|*[:/]tkhwang/tkhwang-ace-vault.git|*[:/]tkhwang/tkhwang-ace-vault/) return 0 ;;
    *) return 1 ;;
  esac
}
remote_url() { git config --get "remote.$1.url" || true; }

# Absolute path for a folder that may not exist yet; relative paths start at $2.
resolve_folder() {
  local path="$1" parent
  # shellcheck disable=SC2088 # matching a literal ~ typed at the prompt
  case "$path" in
    "~") path="$HOME" ;;
    "~/"*) path="$HOME/${path#"~/"}" ;;
    /*) ;;
    *) path="$2/$path" ;;
  esac
  if [ -d "$path" ]; then (cd "$path" && pwd -P); return; fi
  while [ "${path%/}" != "$path" ]; do path="${path%/}"; done
  parent="$(dirname "$path")"
  if [ -d "$parent" ]; then parent="$(cd "$parent" && pwd -P)"; fi
  echo "${parent%/}/$(basename "$path")"
}

# A fresh clone of the user's own vault has only origin: remotes aren't stored in the repo.
connect_upstream() { # connect_upstream <origin> <upstream>
  local answer
  if [ -n "$2" ]; then
    is_template "$2" || die "upstream is already set to $2. Nothing was changed."
    good "The template is already connected as upstream. Nothing was changed."
    return
  fi
  info "This is your own vault: $1"
  info "The template will be added as upstream (fetch only): $TEMPLATE_URL"
  read -r -p "[*] Continue? [y/N] " answer || answer=""
  case "$answer" in y|Y|yes) ;; *) bad "Cancelled. Nothing was changed."; exit 1 ;; esac
  git remote add upstream "$TEMPLATE_URL"
  git remote set-url --push upstream DISABLED # never push notes to the public repo
  good "Template connected as upstream (fetch only)"
  info "To get template updates, see 'Getting template updates' in README.md."
}

# Everything runs from main, so a partly downloaded script does nothing.
main() {
  local usage="usage: ./x/setup.sh [repo-url]"
  [ $# -le 1 ] || die "$usage"
  local url="${1:-}"
  case "$url" in -*) die "$usage" ;; esac
  command -v git >/dev/null 2>&1 || die "git is not installed."

  local start script root="" origin="" upstream=""
  start="$(pwd -P)"
  script="${BASH_SOURCE[0]:-}"
  if [ -f "$script" ] && [ -f "$(dirname "$script")/../ai/rules.md" ]; then
    cd "$(dirname "$script")/.."
    root="$(pwd -P)"
    [ -d .git ] || die "run this in a normal clone of the template, not a worktree or a ZIP download."
    origin="$(remote_url origin)"
    upstream="$(remote_url upstream)"
    if [ -n "$origin" ] && ! is_template "$origin"; then
      [ -z "$url" ] || die "origin is already set to $origin. Nothing was changed."
      connect_upstream "$origin" "$upstream"
      return
    fi
    [ "$(git symbolic-ref --short HEAD 2>/dev/null)" = main ] || die "switch to the main branch first."
    if [ -n "$origin" ] && [ -n "$upstream" ]; then
      die "origin is the template, but an upstream remote also exists. Nothing was changed."
    fi
    is_template "${origin:-$upstream}" || die "this is not a clone of the template."
    info "Using this clone of the template: $root"
  else
    info "No clone found here. The template will be cloned into a new folder."
  fi

  local name="" visibility="" default
  if [ -n "$url" ]; then
    ! is_template "$url" || die "that is the template itself, not your own repo."
    if command -v gh >/dev/null 2>&1; then
      visibility="$(gh repo view "$url" --json visibility --jq .visibility 2>/dev/null | tr '[:upper:]' '[:lower:]' || true)"
    fi
    name="${url%/}"
    name="${name%.git}"
    name="${name##*[:/]}"
  else
    command -v gh >/dev/null 2>&1 || die "gh is not installed. Create an empty repo and pass its URL to this script."
    gh auth status >/dev/null 2>&1 || die "gh is not logged in. Run: gh auth login"

    default=my-vault
    [ -z "$root" ] || default="$(basename "$root")"
    ask name "Repo name [$default]"
    name="${name:-$default}"
    [[ "$name" =~ ^([A-Za-z0-9-]+/)?[A-Za-z0-9._-]+$ ]] || die "invalid repo name: $name"
    ! gh repo view --json name -- "$name" >/dev/null 2>&1 || die "repo '$name' already exists. Nothing was changed."

    ask visibility "Visibility, private or public [private]"
    case "$visibility" in
      ""|private) visibility=private ;;
      public) ;;
      *) die "answer private or public. Nothing was changed." ;;
    esac
  fi

  # Linked worktrees point at this folder by path, so moving it would break them.
  local folder target worktrees=1
  if [ -n "$root" ]; then
    worktrees="$(git worktree list --porcelain | grep -c '^worktree ')"
    default="$(dirname "$root")"
    default="${default%/}/${name##*/}"
    if [ "$worktrees" -gt 1 ] || [ -e "$default" ]; then default="$root"; fi
  else
    default="${start%/}/${name##*/}"
  fi
  ask folder "Folder [$default]"
  target="$(resolve_folder "${folder:-$default}" "$start")"
  if [ "$target" != "$root" ]; then
    [ ! -e "$target" ] || die "$target already exists. Nothing was changed."
    if [ -n "$root" ]; then
      [ "$worktrees" -eq 1 ] || die "this clone has linked worktrees, so it can't be moved. Nothing was changed."
      case "$target/" in "$root"/*) die "can't move the folder into itself. Nothing was changed." ;; esac
    fi
  fi

  echo
  if [ -n "$url" ]; then
    info "Repo:   $url${visibility:+ ($visibility)}"
  else
    info "Repo:   $name (new, $visibility)"
  fi
  if [ -z "$root" ]; then
    info "Folder: $target (new clone)"
  elif [ "$target" = "$root" ]; then
    info "Folder: $target (unchanged)"
  else
    info "Folder: $root -> $target (move)"
  fi
  if [ "$visibility" = public ]; then
    bad "WARNING: this repo is public. Anyone can read every note you push to it."
  fi
  local answer
  read -r -p "[*] Continue? [y/N] " answer || answer=""
  case "$answer" in y|Y|yes) ;; *) bad "Cancelled. Nothing was changed."; exit 1 ;; esac

  if [ "$target" != "$root" ]; then
    mkdir -p "$(dirname "$target")"
    if [ -z "$root" ]; then
      git clone --origin upstream --branch main "$TEMPLATE_URL" "$target" || die "clone failed."
      good "Cloned the template into $target"
    else
      mv "$root" "$target" || die "could not move the folder."
      good "Moved the folder to $target"
    fi
    cd "$target"
  fi

  [ -z "$origin" ] || git remote rename origin upstream
  git remote set-url --push upstream DISABLED # never push notes to the public repo
  good "Template connected as upstream (fetch only)"

  if [ -n "$url" ]; then
    git remote add origin "$url"
  else
    gh repo create "--$visibility" --source=. --remote=origin -- "$name" ||
      die "could not create the repo. Fix the cause, then run ./x/setup.sh in $target"
    good "Created the $visibility repo $name"
  fi
  git push -u origin main ||
    die "push failed. Fix the cause, then run this in $target: git push -u origin main"
  good "Pushed to origin"

  good "Done. Open $target in Obsidian with 'Open folder as vault'."
  if [ "$target" != "$start" ]; then info "Go to your vault: cd $(printf '%q' "$target")"; fi
}

main "$@"
