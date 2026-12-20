#!/bin/sh
set -eu

usage() {
  cat <<'EOF'
Usage: ./install.sh [--skill NAME] [--target agents|claude|all] [--scope user|project] [--force]
       ./install.sh --update [--target agents|claude|all] [--scope user|project]
       ./install.sh --list

Omit --skill for an interactive skill picker.
Targets: agents = ~/.agents/skills, read by Codex and Gemini CLI (aliases: codex, gemini);
claude = ~/.claude/skills; all (default, alias: both) = both folders.
--force replaces an existing copy of the skill. --update refreshes every skill this repo
installed in the chosen locations (run `git pull` first).
EOF
}

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
target="all"
scope="user"
selected=""
force="false"
list_only="false"
update="false"
marker=".mobile-dev-skills"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --skill) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; selected="$2"; shift 2 ;;
    --target) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; target="$2"; shift 2 ;;
    --scope) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; scope="$2"; shift 2 ;;
    --force) force="true"; shift ;;
    --list) list_only="true"; shift ;;
    --update) update="true"; shift ;;
    --help|-h) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done

case "$target" in agents|codex|gemini) target="agents" ;; all|both) target="all" ;; claude) ;; *) printf 'Invalid target: %s\n' "$target" >&2; exit 2 ;; esac
case "$scope" in user|project) ;; *) printf 'Invalid scope: %s\n' "$scope" >&2; exit 2 ;; esac

list_skills() {
  count=0
  for skill_dir in "$repo_root"/skills/*; do
    [ -d "$skill_dir" ] && [ -f "$skill_dir/SKILL.md" ] || continue
    count=$((count + 1))
    skill_name=$(basename "$skill_dir")
    description=$(awk '
      /^description:/ {
        sub(/^description:[[:space:]]*/, "")
        if ($0 == "" || $0 == ">-" || $0 == "|-") {
          getline
          sub(/^[[:space:]]+/, "")
        }
        print
        exit
      }
    ' "$skill_dir/SKILL.md")
    printf '%s\t%s\t%s\n' "$count" "$skill_name" "$description"
  done
}

if [ "$list_only" = "true" ]; then
  list_skills | while IFS="$(printf '\t')" read -r number skill_name description; do
    [ -n "$skill_name" ] && printf '%s. %s — %s\n' "$number" "$skill_name" "$description"
  done
  exit 0
fi

skill_parent() {
  agent="$1"
  if [ "$scope" = "user" ]; then
    case "$agent" in
      agents) parent="${HOME:?HOME is not set}/.agents/skills" ;;
      claude) parent="${HOME:?HOME is not set}/.claude/skills" ;;
    esac
  else
    case "$agent" in
      agents) parent="$PWD/.agents/skills" ;;
      claude) parent="$PWD/.claude/skills" ;;
    esac
  fi
  printf '%s\n' "$parent"
}

# Usage: install_one AGENT SKILL
install_one() {
  agent="$1"
  skill="$2"
  src="$repo_root/skills/$skill"
  parent=$(skill_parent "$agent")
  destination="$parent/$skill"
  if [ -e "$destination" ] && [ "$force" != "true" ]; then
    printf 'Already exists; left unchanged: %s (use --force to replace it)\n' "$destination" >&2
    return 1
  fi
  # Build the new copy beside the old one, then swap, so removed files do not linger
  # and a failed copy leaves the old install intact.
  mkdir -p "$parent"
  staging="$parent/.$skill.installing.$$"
  rm -rf "$staging"
  mkdir "$staging"
  cp "$src/SKILL.md" "$staging/"
  for item in references examples scripts assets LICENSE ATTRIBUTION.md; do
    [ -e "$src/$item" ] && cp -R "$src/$item" "$staging/"
  done
  git -C "$repo_root" rev-parse --short HEAD > "$staging/$marker" 2>/dev/null || : > "$staging/$marker"
  rm -rf "$destination"
  mv "$staging" "$destination"
  printf 'Installed %s for %s: %s\n' "$skill" "$agent" "$destination"
}

agents() {
  case "$target" in
    all) printf 'agents\nclaude\n' ;;
    *) printf '%s\n' "$target" ;;
  esac
}

if [ "$update" = "true" ]; then
  force="true"
  updated=0
  for agent in $(agents); do
    parent=$(skill_parent "$agent")
    for src in "$repo_root"/skills/*/; do
      skill=$(basename "$src")
      [ -f "$src/SKILL.md" ] && [ -d "$parent/$skill" ] || continue
      if [ ! -f "$parent/$skill/$marker" ]; then
        printf 'Skipped %s: not installed by this repo, or installed before --update existed. Run --skill %s --force once.\n' "$parent/$skill" "$skill" >&2
        continue
      fi
      install_one "$agent" "$skill" && updated=$((updated + 1))
    done
  done
  [ "$updated" -gt 0 ] || printf 'No installed skills from this repo found for --target %s --scope %s.\n' "$target" "$scope"
  exit 0
fi

if [ -z "$selected" ]; then
  if [ ! -t 0 ]; then
    printf 'Choose a skill with --skill NAME. Available skills:\n' >&2
    "$0" --list >&2
    exit 2
  fi
  printf 'Available skills:\n'
  list_skills | while IFS="$(printf '\t')" read -r number skill_name description; do
    [ -n "$skill_name" ] && printf '%s. %s — %s\n' "$number" "$skill_name" "$description"
  done
  printf 'Choose a number or enter a skill name: '
  read -r choice
  case "$choice" in
    ''|*[!0-9]*) selected="$choice" ;;
    *) selected=$(list_skills | awk -F '\t' -v n="$choice" '$1 == n { print $2 }') ;;
  esac
fi

skill_dir="$repo_root/skills/$selected"
if [ ! -f "$skill_dir/SKILL.md" ]; then
  printf 'Unknown skill: %s\nAvailable skills:\n' "$selected" >&2
  "$0" --list >&2
  exit 2
fi

status=0
for agent in $(agents); do
  install_one "$agent" "$selected" || status=1
done
exit "$status"
