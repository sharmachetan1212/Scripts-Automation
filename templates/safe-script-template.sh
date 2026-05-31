#!/usr/bin/env bash
set -euo pipefail

DRY_RUN=false
NAME=""

usage() {
  cat <<USAGE
Usage: ./safe-script-template.sh --name VALUE [--dry-run]

Options:
  --name VALUE   Name or target value to process
  --dry-run      Show what would happen without making changes
  --help         Show this help message
USAGE
}

log() {
  printf '[safe-script-template] %s\n' "$*"
}

die() {
  printf 'Error: %s\n\n' "$*" >&2
  usage >&2
  exit 1
}

run_cmd() {
  if [[ "$DRY_RUN" == true ]]; then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
    return 0
  fi

  "$@"
}

parse_args() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --name)
        [[ $# -ge 2 && -n "${2:-}" ]] || die "--name requires a value"
        NAME="$2"
        shift 2
        ;;
      --dry-run)
        DRY_RUN=true
        shift
        ;;
      --help)
        usage
        exit 0
        ;;
      *)
        die "unknown option: $1"
        ;;
    esac
  done

  [[ -n "$NAME" ]] || die "--name is required"
}

main() {
  parse_args "$@"

  log "target: $NAME"
  run_cmd mkdir -p "output/$NAME"
}

main "$@"
