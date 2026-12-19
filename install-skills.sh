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
  while IFS= read -r -d '' skill_file; do
    skill="${skill_file%/SKILL.md}"
    skill_name=$(sed -n 's/^name:[[:space:]]*//p' "$skill_file" | head -n 1)
    if [[ ! $skill_name =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
      printf 'Missing or invalid skill name in %s\n' "$skill_file" >&2
      status=1
      continue
    fi
    target="$destination/$skill_name"
    if [[ -L $target && $(readlink "$target") == "$skill" ]]; then
      printf 'Already linked: %s\n' "$target"
    elif [[ -e $target || -L $target ]]; then
      printf 'Skill destination already exists and is not the shared link: %s\n' "$target" >&2
      status=1
    else
      ln -s "$skill" "$target" || { status=1; continue; }
      printf 'Linked: %s\n' "$target"
    fi
  done < <(find "$skills_source" -mindepth 2 -type f -name SKILL.md -print0)
done

exit "$status"
