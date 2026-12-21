#!/usr/bin/env bash
# Steps a new Mac needs that nix-darwin can't do declaratively: trust the
# Brewfile's taps, install mise toolchains, seed the gitignored current-* files,
# and clone the zsh and tmux plugin managers. Idempotent; safe to re-run.
#
#   scripts/bootstrap.sh --taps   # before the first darwin-rebuild switch
#   scripts/bootstrap.sh          # after it (links and packages are in place)
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

# brew refuses formulae from an untrusted tap, and nix-darwin's `brew bundle`
# then fails the whole switch. Trust lives in ~/.homebrew/trust.json, per machine.
trust_taps() {
  local taps
  taps=$(sed -nE 's/^tap "([^"]+)".*/\1/p' Brewfile)
  [ -n "$taps" ] || return 0
  # shellcheck disable=SC2086 # one word per tap
  brew trust --tap $taps
}

if [[ ${1:-} == --taps ]]; then
  trust_taps
  echo "taps trusted. now run the first switch (see README → Install)."
  exit 0
fi

trust_taps

# runtimes and dev CLIs from .config/mise/config.toml (linked by home-manager)
mise install

# default font (gitignored; scripts/set-font.sh swaps it)
CURRENT_FONT="$HOME/.config/kitty/current-font.conf"
[ -f "$CURRENT_FONT" ] || cp .config/kitty/fonts/jetbrains-mono.conf "$CURRENT_FONT"

# default theme (gitignored; scripts/set-theme.sh swaps it)
scripts/set-theme.sh --seed dive-to-the-heart

# zsh plugin manager; .zshrc sources it from here
ANTIDOTE="$HOME/.antidote"
[ -d "$ANTIDOTE" ] || git clone --depth 1 https://github.com/mattmc3/antidote.git "$ANTIDOTE"

# tmux plugin manager (plugins are not vendored)
TPM="$HOME/.config/tmux/plugins/tpm"
[ -d "$TPM" ] || git clone --depth 1 https://github.com/tmux-plugins/tpm "$TPM"

echo
echo "done. open tmux and press <prefix> + I (prefix is C-s) to install plugins."
