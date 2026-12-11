#!/usr/bin/env bash
# Install the delusional-100x skill for one or more AI coding tools.
#
#   bash install.sh                      # user-level, shared dir + Claude Code
#   bash install.sh --project            # into the current project
#   bash install.sh --tool cursor --tool gemini
#   bash install.sh --all                # every known tool directory
#   bash install.sh --dest some/dir      # any other skills directory
#   bash install.sh --single-file PATH   # one-file edition, for tools with no skill loader
#   bash install.sh --list               # show where each tool looks
#
# Run from a clone, or pipe from curl: the script fetches the repo if the skill is not beside it.
set -eu

REPO_URL="https://github.com/ashpfife/delusional-100x.git"
NAME="delusional-100x"
scope="user"
tools=""
dests=""
single=""
dry=0

# tool | project dir | user dir   (skills directories; the skill goes in <dir>/delusional-100x)
table() {
  cat <<'T'
agents|.agents/skills|~/.agents/skills
claude|.claude/skills|~/.claude/skills
codex|.agents/skills|~/.agents/skills
cursor|.cursor/skills|~/.cursor/skills
gemini|.gemini/skills|~/.gemini/skills
copilot|.github/skills|~/.copilot/skills
windsurf|.windsurf/skills|~/.agents/skills
cline|.cline/skills|~/.cline/skills
roo|.roo/skills|~/.roo/skills
opencode|.opencode/skills|~/.config/opencode/skills
amp|.agents/skills|~/.config/agents/skills
goose|.agents/skills|~/.agents/skills
kiro|.kiro/skills|~/.kiro/skills
junie|.junie/skills|~/.junie/skills
zed|.agents/skills|~/.agents/skills
T
}

usage() { sed -n '2,12p' "$0" 2>/dev/null | sed 's/^# \{0,1\}//'; }

while [ $# -gt 0 ]; do
  case "$1" in
    --project) scope="project" ;;
    --user|--global) scope="user" ;;
    --tool) shift; tools="$tools ${1:?--tool needs a name}" ;;
    --all) tools="$(table | cut -d'|' -f1 | tr '\n' ' ')" ;;
    --dest) shift; dests="$dests
${1:?--dest needs a directory}" ;;
    --single-file) shift; single="${1:?--single-file needs a path}" ;;
    --dry-run) dry=1 ;;
    --list) printf '%-10s %-18s %s\n' TOOL PROJECT USER; table | awk -F'|' '{printf "%-10s %-18s %s\n",$1,$2,$3}'; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "unknown option: $1 (try --help)" >&2; exit 2 ;;
  esac
  shift
done

# Locate the source, fetching it if this script was piped from curl
here="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
cleanup=""
if [ ! -f "$here/skills/$NAME/SKILL.md" ]; then
  command -v git >/dev/null 2>&1 || { echo "git is needed to fetch the skill" >&2; exit 1; }
  cleanup="$(mktemp -d)"
  trap 'rm -rf "$cleanup"' EXIT
  git clone --quiet --depth 1 "$REPO_URL" "$cleanup/repo"
  here="$cleanup/repo"
fi
src="$here/skills/$NAME"

if [ -n "$single" ]; then
  if [ "$dry" = 1 ]; then echo "would write $single"; else
    mkdir -p "$(dirname "$single")"
    cp "$here/dist/$NAME.md" "$single"
    echo "wrote $single"
  fi
  [ -z "$tools" ] && [ -z "$dests" ] && exit 0
fi

[ -z "$tools" ] && [ -z "$dests" ] && tools="agents claude"

for t in $tools; do
  row="$(table | grep "^$t|" || true)"
  [ -n "$row" ] || { echo "unknown tool: $t (see --list)" >&2; exit 2; }
  if [ "$scope" = "project" ]; then d="$(printf '%s' "$row" | cut -d'|' -f2)"; else d="$(printf '%s' "$row" | cut -d'|' -f3)"; fi
  dests="$dests
$d"
done

printf '%s\n' "$dests" | sed '/^$/d' | sort -u | while IFS= read -r d; do
  case "$d" in "~/"*) d="$HOME/${d#\~/}" ;; esac
  target="$d/$NAME"
  if [ "$dry" = 1 ]; then echo "would install to $target"; continue; fi
  mkdir -p "$d"
  rm -rf "$target"
  cp -R "$src" "$target"
  echo "installed $target"
done
