#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
CHECK="$ROOT_DIR/bin/vimrc-check.sh"
INSTALL="$ROOT_DIR/bin/install-vimrc.sh"
PROFILE="$ROOT_DIR/config/vim-basics.yml"

assert_contains() {
  local file="$1"
  local text="$2"
  grep -Fq "$text" "$file" || { printf 'missing text in %s: %s\n' "$file" "$text" >&2; exit 1; }
}

assert_line() {
  local file="$1"
  local text="$2"
  grep -Fxq "$text" "$file" || { printf 'missing line in %s: %s\n' "$file" "$text" >&2; exit 1; }
}

printf 'check: vimrc settings\n'
"$CHECK"

printf 'check: installer help\n'
"$INSTALL" --help | grep -Fq 'usage:'

printf 'check: installer copy\n'
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
"$INSTALL" --copy --target "$TMP_DIR/vimrc" >/dev/null
[ -f "$TMP_DIR/vimrc" ] || { printf 'installer did not create target\n' >&2; exit 1; }
assert_line "$TMP_DIR/vimrc" 'set number'

printf 'check: checker rejects incomplete file\n'
printf 'set number\n' > "$TMP_DIR/incomplete.vimrc"
if "$CHECK" "$TMP_DIR/incomplete.vimrc" >/dev/null 2>&1; then
  printf 'checker accepted incomplete vimrc\n' >&2
  exit 1
fi

printf 'check: profile labels\n'
assert_contains "$PROFILE" 'profile: minimal'
assert_contains "$PROFILE" 'strip_trailing_whitespace: true'
assert_contains "$PROFILE" 'install_git_hooks: false'

printf 'ok: all checks passed\n'
