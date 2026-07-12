#!/usr/bin/env bash
# Symlink skills from this repo into common agent skill directories.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILLS_SRC="$ROOT/skills"

if [[ ! -d "$SKILLS_SRC" ]]; then
  echo "No skills/ directory at $SKILLS_SRC" >&2
  exit 1
fi

TARGETS=(
  "$HOME/.grok/skills"
  "$HOME/.codex/skills"
  "$HOME/.claude/skills"
  "$HOME/.cursor/skills"
  "$HOME/.agents/skills"
)

linked=0
skipped=0

for dest_root in "${TARGETS[@]}"; do
  parent="$(dirname "$dest_root")"
  if [[ ! -d "$parent" ]]; then
    echo "skip  $dest_root (parent missing — tool not installed?)"
    skipped=$((skipped + 1))
    continue
  fi
  mkdir -p "$dest_root"

  shopt -s nullglob
  for skill_dir in "$SKILLS_SRC"/*/; do
    name="$(basename "$skill_dir")"
    if [[ ! -f "$skill_dir/SKILL.md" ]]; then
      echo "warn  $name has no SKILL.md — skipping"
      continue
    fi
    target="$dest_root/$name"
    src="$(cd "$skill_dir" && pwd)"

    if [[ -L "$target" ]]; then
      current="$(readlink "$target")"
      if [[ "$current" == "$src" ]]; then
        echo "ok    $target → $src"
        linked=$((linked + 1))
        continue
      fi
      echo "replace symlink $target (was → $current)"
      rm "$target"
    elif [[ -e "$target" ]]; then
      backup="$target.bak.$(date +%Y%m%d%H%M%S)"
      echo "backup existing $target → $backup"
      mv "$target" "$backup"
    fi

    ln -s "$src" "$target"
    echo "link  $target → $src"
    linked=$((linked + 1))
  done
done

echo
echo "Done. Linked/updated: $linked  (skipped tool homes: $skipped)"
echo "Edit skills under: $SKILLS_SRC"
