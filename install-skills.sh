#!/usr/bin/env bash

set -u

checkout=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
skills_source="$checkout/skills"
status=0

declare -a destinations=("$HOME/.agents/skills" "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills")

for destination in "${destinations[@]}"; do
  if ! mkdir -p "$destination"; then
    printf 'Could not create skills directory: %s\n' "$destination" >&2
    status=1
    continue
  fi
  for skill in "$skills_source"/*; do
    [[ -d $skill ]] || continue
    target="$destination/${skill##*/}"
    if [[ -L $target && $(readlink "$target") == "$skill" ]]; then
      printf 'Already linked: %s\n' "$target"
    elif [[ -e $target || -L $target ]]; then
      printf 'Skill destination already exists and is not the shared link: %s\n' "$target" >&2
      status=1
    else
      ln -s "$skill" "$target" || { status=1; continue; }
      printf 'Linked: %s\n' "$target"
    fi
  done
done

exit "$status"
