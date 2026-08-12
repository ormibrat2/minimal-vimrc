# minimal-vimrc

Minimal Vim setup for predictable edits: absolute line numbers, four-space indentation, visible whitespace, and no plugin manager.

## Quick start

Clone and install the vimrc as a symlink:

```sh
git clone https://github.com/ormibrat2/minimal-vimrc.git
cd minimal-vimrc
./bin/install-vimrc.sh
```

Expected output:

```text
installed /home/me/minimal-vimrc/.vimrc -> /home/me/.vimrc
```

Use a copy instead of a symlink when you want to edit the installed file:

```sh
./bin/install-vimrc.sh --copy --target ~/.vimrc.local
```

## What it sets

- `number` for absolute line numbers; relative numbers stay off.
- `expandtab`, `tabstop=4`, `shiftwidth=4`, and `softtabstop=4` for spaces.
- `autoindent` and `smartindent` for ordinary code and config edits.
- `wrap`, `linebreak`, and `scrolloff=4` for readable scrolling.
- `undofile` and `swapfile` directories under `~/.vim/`.
- `list` and `listchars` so tabs and trailing spaces are visible.
- `nomodeline` so untrusted files cannot set options.

Trailing whitespace is stripped before every write. The vimrc does not install
git hooks, but it pairs cleanly with a pre-commit hook that rejects trailing
whitespace or mixed indentation.

## Check the settings

Run the checker before installing. It fails when a required setting is missing:

```sh
./bin/vimrc-check.sh
```

Expected output:

```text
ok: .vimrc contains required settings
```

The checker is intentionally small. It greps for exact `set` lines and checks
that the documented YAML profile exists. It does not start Vim.

## Project layout

```text
.vimrc                 core editor settings
.editorconfig          indentation for this repository
bin/install-vimrc.sh   idempotent installer
bin/vimrc-check.sh     setting checker
config/vim-basics.yml  documented profile
tests/run-checks.sh    checker and installer tests
```

## Development and tests

Run the full local suite:

```sh
./tests/run-checks.sh
```

The suite exercises the checker, the installer help path, and the YAML profile
labels. It uses only `bash`, `grep`, and `install`; there are no downloads.

## Limitations

This is not a distribution. It has no plugin manager, language server setup, or
theme bundle. Tested with Vim 8 and Neovim 0.9 on Linux. Some terminal colors
may need adjustment for light backgrounds. Licensed under MIT.
