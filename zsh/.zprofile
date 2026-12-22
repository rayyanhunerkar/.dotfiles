# ~/.zprofile — login shells only.

# Homebrew's environment (HOMEBREW_*, completions, INFOPATH) without its PATH
# change: shellenv puts /opt/homebrew/bin first, which would let a brew copy
# shadow Nix's. nix/darwin.nix already puts it on PATH, after the Nix dirs.
if [[ -x /opt/homebrew/bin/brew ]]; then
  () {
    local saved=$PATH
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
    PATH=$saved
  }
fi
