#!/usr/bin/env bash

set -u

checkout=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
skills_source="$checkout/skills"
status=0

declare -a destinations=("$HOME/.agents/skills" "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills")
declare -a skill_files=()
declare -A current_name_for_source=()
declare -A source_for_current_name=()

while IFS= read -r -d '' skill_file; do
  skill="${skill_file%/SKILL.md}"
  skill_name=$(sed -n 's/^name:[[:space:]]*//p' "$skill_file" | head -n 1)
  if [[ ! $skill_name =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
    printf 'Missing or invalid skill name in %s\n' "$skill_file" >&2
    status=1
    continue
  fi
  if [[ -n ${source_for_current_name[$skill_name]:-} ]]; then
    printf 'Duplicate skill name %s in %s and %s\n' "$skill_name" "${source_for_current_name[$skill_name]}" "$skill" >&2
    status=1
    continue
  fi
  skill_files+=("$skill_file")
  current_name_for_source["$skill"]="$skill_name"
  source_for_current_name["$skill_name"]="$skill"
done < <(find "$skills_source" -mindepth 2 -type f -name SKILL.md -print0)

if (( status != 0 )); then
  exit "$status"
fi

for destination in "${destinations[@]}"; do
  if ! mkdir -p "$destination"; then
    printf 'Could not create skills directory: %s\n' "$destination" >&2
    status=1
    continue
  fi

  for link in "$destination"/*; do
    if [[ ! -L $link ]]; then
      continue
    fi
    linked_source=$(readlink "$link")
    expected_name=${current_name_for_source[$linked_source]:-}
    if [[ -n $expected_name && ${link##*/} != "$expected_name" ]]; then
      if rm -- "$link"; then
        printf 'Removed stale skill link: %s\n' "$link"
      else
        printf 'Could not remove stale skill link: %s\n' "$link" >&2
        status=1
      fi
    fi
  done

  for skill_file in "${skill_files[@]}"; do
    skill="${skill_file%/SKILL.md}"
    skill_name=$(sed -n 's/^name:[[:space:]]*//p' "$skill_file" | head -n 1)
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
  done
done

exit "$status"
