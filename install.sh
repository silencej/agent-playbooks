#!/usr/bin/env bash

set -u

begin='<!-- BEGIN Agent Playbooks -->'
end='<!-- END Agent Playbooks -->'
checkout=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1
source_file="$checkout/personal/AGENTS.md"

error() {
  printf '%s\n' "$*" >&2
  return 1
}

install_codex() {
  local destination=$1 override="${1%/*}/AGENTS.override.md"
  if [[ ! -L $destination || $(readlink "$destination") != "$source_file" ]]; then
    if [[ -e $destination || -L $destination ]]; then
      error "$destination already exists and is not the shared link"
      return 1
    fi
    if (( dry_run )); then
      printf 'codex: would link %s to %s\n' "$destination" "$source_file"
    else
      ln -s "$source_file" "$destination" || return 1
    fi
  elif (( dry_run )); then
    printf 'codex: already linked at %s\n' "$destination"
  fi
  if [[ -s $override ]]; then
    printf 'codex: %s takes precedence over %s\n' "$override" "$destination" >&2
  fi
}

write_block() {
  printf '%s\n%s\n%s\n' "$begin" "$1" "$end"
}

merge_config() {
  local path=$1 instructions=$2 line newline state=before last_line= last_newline=
  if [[ -f $path ]]; then
    while :; do
      newline=$'\n'
      if ! IFS= read -r line; then
        [[ -n $line ]] || break
        newline=
      fi
      case "${line%$'\r'}" in
        "$begin")
          [[ $state == before ]] || return 1
          state=inside
          write_block "$instructions" || return 1
          ;;
        "$end")
          [[ $state == inside ]] || return 1
          state=after
          ;;
        *)
          if [[ $state != inside ]]; then
            printf '%s%s' "$line" "$newline" || return 1
          fi
          ;;
      esac
      last_line=$line
      last_newline=$newline
    done < "$path"
  fi

  case "$state" in
    inside) return 1 ;;
    before)
      if [[ -n ${last_line%$'\r'} ]]; then
        printf '\n' || return 1
        if [[ -z $last_newline ]]; then
          printf '\n' || return 1
        fi
      fi
      write_block "$instructions"
      ;;
  esac
}

install_config() (
  local destination=$1 instructions=$2 path=$1 target temporary hops=0
  while [[ -L $path ]]; do
    (( ++hops <= 40 )) || { error "$destination has too many symbolic links"; return 1; }
    target=$(readlink "$path") || return 1
    case "$target" in
      /*) path=$target ;;
      *) path="${path%/*}/$target" ;;
    esac
  done
  if [[ -e $path || $path != "$destination" ]]; then
    [[ -f $path && -r $path && ! $path -ef $source_file ]] || {
      error "$destination must refer to a readable file other than the shared source"
      return 1
    }
  fi
  if (( dry_run )); then
    if ! merge_config "$path" "$instructions" > /dev/null; then
      error "$destination has incomplete or duplicate Agent Playbooks markers"
    elif [[ ! -e $path ]]; then
      printf '%s: would create %s\n' "$tool" "$destination"
    elif cmp -s "$path" <(merge_config "$path" "$instructions"); then
      printf '%s: already up to date at %s\n' "$tool" "$destination"
    else
      printf '%s: would update %s\n' "$tool" "$destination"
    fi
    return $?
  fi
  temporary=$(mktemp "${path%/*}/.agent-playbooks.XXXXXXXX") || return 1
  trap 'unlink "$temporary" 2>/dev/null || :' EXIT
  if [[ -f $path ]]; then
    cp -p "$path" "$temporary" || return 1
  fi
  if ! merge_config "$path" "$instructions" > "$temporary"; then
    error "$destination has incomplete or duplicate Agent Playbooks markers"
    return 1
  fi
  if ! cmp -s "$path" "$temporary"; then
    mv -f "$temporary" "$path" || return 1
  fi
)

dry_run=0
if [[ ${1:-} == --dry-run ]]; then
  dry_run=1
  shift
fi
if [[ ${1:-} == --help || ${1:-} == -h ]]; then
  printf 'Usage: %s [--dry-run] [codex] [gemini] [claude]\nRuns all three installers when no tools are listed.\n' "$0"
  exit 0
fi
if (( $# == 0 )); then
  set -- codex gemini claude
fi
for tool in "$@"; do
  case "$tool" in
    codex|gemini|claude) ;;
    *) error "Unknown tool: $tool"; exit 2 ;;
  esac
done

shared=$(cat "$source_file") || exit 1
if [[ $shared != *[![:space:]]* || $shared == *"$begin"* || $shared == *"$end"* ]]; then
  error "$source_file is empty or contains reserved installer markers"
  exit 1
fi

status=0
for tool in "$@"; do
  case "$tool" in
    codex) destination="${CODEX_HOME:-$HOME/.codex}/AGENTS.md" ;;
    gemini) destination="$HOME/.gemini/GEMINI.md" ;;
    claude) destination="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/CLAUDE.md" ;;
  esac
  case "$destination" in
    '~/'*) destination="$HOME/${destination:2}" ;;
    /*) ;;
    *) destination="$PWD/$destination" ;;
  esac
  if (( ! dry_run )) && ! mkdir -p "${destination%/*}"; then
    status=1
    continue
  fi
  case "$tool" in
    codex) install_codex "$destination" ;;
    gemini) install_config "$destination" "$shared" ;;
    claude)
      if [[ $source_file == *$'\n'* || $source_file == *$'\r'* || $source_file == *$'\t'* ]]; then
        error "Claude Code import paths cannot contain line breaks or tabs"
      else
        install_config "$destination" "@${source_file// /\\ }"
      fi
      ;;
  esac
  if (( $? == 0 )); then
    if (( ! dry_run )); then
      printf '%s: %s\n' "$tool" "$destination"
    fi
  else
    status=1
  fi
done
exit "$status"
