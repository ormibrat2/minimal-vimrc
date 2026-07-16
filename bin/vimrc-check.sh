#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
VIMRC="${1:-$ROOT_DIR/.vimrc}"
PROFILE="$ROOT_DIR/config/vim-basics.yml"

fail() {
  printf 'fail: %s\n' "$1" >&2
  exit 1
}

[ -f "$VIMRC" ] || fail "missing vimrc: $VIMRC"
[ -f "$PROFILE" ] || fail "missing profile: $PROFILE"

require_line() {
  local expected="$1"
  grep -Fq "$expected" "$VIMRC" || fail "missing line: $expected"
}

require_key() {
  local key="$1"
  grep -Eq "^[[:space:]]*$key:" "$PROFILE" || fail "missing profile key: $key"
}

require_line 'set number'
require_line 'set norelativenumber'
require_line 'set expandtab'
require_line 'set tabstop=4'
require_line 'set shiftwidth=4'
require_line 'set softtabstop=4'
require_line 'set autoindent'
require_line 'set smartindent'
require_line 'set nomodeline'
require_line 'set undofile'
require_line 'set list'
require_line 'set background=dark'

require_key 'version'
require_key 'profile'
require_key 'settings'
require_key 'filetypes'
require_key 'hooks'

printf 'ok: %s contains required settings\n' "$VIMRC"
