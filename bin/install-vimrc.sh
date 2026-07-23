#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
SOURCE="$ROOT_DIR/.vimrc"
TARGET="${HOME}/.vimrc"
MODE="link"

usage() {
  printf 'usage: %s [--copy] [--target PATH]\n' "$0"
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --copy)
      MODE="copy"
      shift
      ;;
    --target)
      [ "$#" -ge 2 ] || { printf 'missing value for --target\n' >&2; exit 2; }
      TARGET="$2"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

[ -f "$SOURCE" ] || { printf 'missing source: %s\n' "$SOURCE" >&2; exit 1; }
mkdir -p "$(dirname -- "$TARGET")"

if [ "$MODE" = "copy" ]; then
  install -m 0644 "$SOURCE" "$TARGET"
else
  ln -sfn "$SOURCE" "$TARGET"
fi

printf 'installed %s -> %s\n' "$SOURCE" "$TARGET"
