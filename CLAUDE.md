# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

macOS dotfiles for a themed terminal stack, deployed with nix-darwin and home-manager on Lix. `README.md` holds the user-facing reference: theme palettes, keybindings, nvim language table.

There is no build or CI. Verify a change with `scripts/check.sh`: it parses shell, JSON, kitty and zellij config, confirms every theme has every file, evaluates the nix-darwin config without building it, checks Nix files with nixfmt, statix (`statix.toml`) and deadnix, and fails if generated files drifted from their sources. Format Nix with `nixfmt flake.nix nix/*.nix`. It writes nothing to the working tree. After running a generator, read `git diff` to confirm only the intended files changed.

## Deployment

Repo root must be `~/.dotfiles`. `flake.nix` defines `darwinConfigurations.<LocalHostName>` (currently `Rayyans-MacBook-Pro-2`); `rebuild` (`sudo darwin-rebuild switch --flake ~/.dotfiles`) applies it and `rollback` undoes the last switch. Both change the live system: run them only when asked. Flakes only see files git tracks, so `git add` a new nix file before evaluating.

| File | Owns |
|---|---|
| `nix/darwin.nix` | Lix and `nix.conf`, `/etc/zsh*`, system `PATH`, macOS defaults, Touch ID sudo, firewall, and running `brew bundle` on the Brewfile |
| `nix/home.nix` | every config link into `~` and `~/.config` |
| `nix/packages.nix` | CLI tools and fonts from nixpkgs: everyday CLIs, tmux, zellij, neovim, oh-my-posh, cloud/infra CLIs, media and OCR tools |
| `Brewfile` | GUI apps, Apple dev tools, fast-moving tools (mise, opencode, yt-dlp), tap-only formulae, and anything nixpkgs lacks |
| `.config/mise/config.toml` | language runtimes and any CLI a project might pin; never add those to the Brewfile |
| `scripts/bootstrap.sh` | what Nix can't declare: trusting the Brewfile's taps, `mise install`, seeding `current-*` files, cloning antidote and tpm |

home-manager links point at this working copy (`mkOutOfStoreSymlink`), not the read-only store, so edits apply live and runtime `current-*` files land inside the working tree. They are gitignored, and `.gitignore` must gain a line for any new one. A new `~/.config/<tool>` dir needs an entry in `configDirs` in `nix/home.nix`. `~/.config/git` and `~/.config/containers` are real directories with individual links inside, because git and podman write runtime files there.

A new CLI tool goes in `nix/packages.nix` when nixpkgs has it; moving one from the Brewfile means deleting the Brewfile line too, or `rebuild` reinstalls it through `brew bundle`. `/etc/zshenv` (nix-darwin) rebuilds `PATH` for every shell; `/opt/homebrew/bin` is in it through `environment.systemPath`, after the Nix paths. `zsh/.zshenv` adds user dirs (`~/.cargo/bin` last, so it never shadows Nix) and `zsh/.zprofile` loads `brew shellenv` without its PATH change; keep Nix ahead of Homebrew. `/etc/zshrc` must not run compinit or set a prompt: `~/.zshrc` owns both.

## Theme system

A theme is one basename across per-tool `themes/` dirs. `scripts/set-theme.sh` copies each to its `current-*` destination, then hands oh-my-posh to `set-prompt.sh` so a chosen shape survives the switch. A theme's existence is defined by its kitty file; other missing files are skipped with a warning. That copy table is the only list of theme files: `bootstrap.sh` and `check.sh` both use it through `set-theme.sh --seed`, which fills in missing files without reloading anything.

Generated files are tracked, so change the source and regenerate:

| Output | Source | Regenerate |
|---|---|---|
| `.config/nvim/themes/*.lua` | `.config/kitty/themes/*.conf` | `scripts/gen-nvim-themes.py` |
| `.config/zed/palettes/*.json` | `.config/kitty/themes/*.conf` | `scripts/gen-zed-themes.py` |
| `.config/oh-my-posh/palettes/*.json`, `.config/git/themes/*`, `.config/zsh/themes/*`, `.config/zellij/palettes/*.kdl` | theme table `T` in `scripts/gen-theme-extras.py` | `scripts/gen-theme-extras.py` |
| `.config/oh-my-posh/shapes/*.omp.json` | `scripts/gen-omp-shapes.py` | same script |

Handwritten per theme: kitty, tmux, oh-my-posh `themes/*.omp.json`, fastfetch.

The nvim and Zed generators share their kitty-to-editor color derivation in `scripts/kitty_palette.py`; change it there so both editors stay in step.

So a new theme takes the four handwritten files, an entry in `T`, all three theme generators, then a font pairing in `scripts/set-look.sh`. Shapes colour only through palette roles (`p:accent`, `p:warn`, ...) so every shape works with every theme; `set-prompt.sh` merges shape and palette with `jq`.

- `set-theme.sh`, `set-prompt.sh`, `set-font.sh` and `set-look.sh` change the user's live kitty, zellij, tmux and nvim sessions. tmux is the daily driver (kitty launches it); `set-theme` re-sources its config. zellij polls `themes/` and recolors running sessions by itself. Run them only when asked; prove a change with the generators and `git diff` instead.
- `set-theme` and friends are interactive aliases; scripts call the `.sh` names, which `.zshrc` puts on PATH.

## Shell

`zsh/.zshrc` section order is load-bearing and documented at the top of the file; place additions in the matching section. Machine-specific and work config goes in the untracked `~/.zshrc.local`.

## nvim

AstroNvim v6. Commit `lazy-lock.json` when plugin versions change.
