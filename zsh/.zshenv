# ~/.zshenv — read by every zsh, scripts included. PATH only; keep it cheap.
#
# Runs after /etc/zshenv (nix-darwin), which has already set the base PATH:
# Nix, then Homebrew, then the system. ~/.zshrc adds the interactive entries.
#
# Each dir is added only when missing, so a nested shell keeps the order its
# parent set up (mise's versions first) instead of having these jump the queue.

typeset -U path

# Standalone installers: ~/.local/bin (claude, uv tools) and the Codon compiler.
for dir in "$HOME/.local/bin" "$HOME/.codon/bin"; do
  [[ -d $dir ]] && ((! ${path[(Ie)$dir]})) && path=("$dir" $path)
done
unset dir

# `cargo install`ed CLIs (sqlx, cargo-tauri, ...). Last, so a stale copy here
# never shadows Nix's: rustup, cargo and rustc come from nix/packages.nix.
[[ -d $HOME/.cargo/bin ]] && path+=("$HOME/.cargo/bin")
