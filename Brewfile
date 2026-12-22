# Homebrew packages: GUI apps, Apple dev tools, fast-moving tools and tap-only
# formulae. CLI tools and fonts that nixpkgs has live in nix/packages.nix;
# language runtimes and project-pinned dev CLIs live in
# .config/mise/config.toml — don't add node/python/go/java/terraform here.
#
#   rebuild                                            # nix-darwin runs brew bundle on this file
#   brew bundle --file ~/.dotfiles/Brewfile            # install what's missing
#   brew bundle cleanup --file ~/.dotfiles/Brewfile    # list what isn't declared
#   brew bundle cleanup --file ~/.dotfiles/Brewfile --force   # ...and remove it
#
# Rule of thumb: Nix owns CLI tools and fonts, brew owns apps and what nixpkgs
# lacks or lags on, mise owns anything a project might pin.

# Third-party taps. brew refuses to read an untrusted tap, which also hides its
# formulae from `brew leaves`; `brew trust <tap>` once per machine.
tap "anomalyco/tap"
tap "antoniorodr/memo"
tap "bagonyi/formulae"
tap "steipete/tap"
tap "yakitrak/yakitrak"

# ── shell and terminal ────────────────────────────────────────────────────
brew "mise"

# ── everyday CLI ──────────────────────────────────────────────────────────
brew "grep"
brew "git"
brew "gnupg" # nixpkgs has the older 2.4 series
brew "mole"
brew "luarocks" # nvim plugins build with it
brew "anomalyco/tap/opencode"
brew "antoniorodr/memo/memo"         # Apple Notes CLI
brew "steipete/tap/imsg"             # iMessage CLI
brew "yakitrak/yakitrak/notesmd-cli" # formerly obsidian-cli
brew "bagonyi/formulae/leveldb@1.22"

# ── media, documents, OCR ─────────────────────────────────────────────────
brew "yt-dlp"

# ── Apple platform (need Xcode alongside) ─────────────────────────────────
brew "cocoapods"
brew "ios-deploy"
brew "xcodegen"
brew "libimobiledevice"

# ── apps ──────────────────────────────────────────────────────────────────
cask "kitty"
cask "iina"
cask "libreoffice"
cask "obs"
cask "obsidian"
brew "nicotine-plus" # GTK app, a formula not a cask
cask "zed"

