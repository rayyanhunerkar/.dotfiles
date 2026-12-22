# CLI tools from nixpkgs (moved from the Brewfile). GUI apps, Apple dev tools,
# fast-moving tools and tap-only formulae stay in the Brewfile.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # everyday CLI
    bat
    btop
    eza
    fd
    ripgrep
    jq
    tree
    wget
    aria2
    pastel
    dive
    lazygit
    gh
    fastfetch
    zoxide
    direnv
    fzf
    mise # runtimes and pinned dev CLIs; versions in .config/mise/config.toml

    # cloud and infra
    awscli2
    azure-cli
    docker-compose
    go-migrate
    helmify
    nats-server
    natscli
    gogcli
    unbound
    # Nix's gcloud is read-only: `gcloud components install` fails, so add
    # components here and rebuild.
    (google-cloud-sdk.withExtraComponents (
      with google-cloud-sdk.components;
      [
        gke-gcloud-auth-plugin
        kubectl
        bq
        gsutil
        beta
        gcloud-crc32c
      ]
    ))

    # media, documents, OCR
    ffmpeg-full # brew's ffmpeg has this codec set; plain `ffmpeg` has fewer
    pandoc
    poppler-utils
    tesseract
    llvmPackages_23.clang-tools # clang-format; default clang-tools is 21, brew was 23

    # terminal and editor (luarocks stays in brew)
    tmux
    zellij
    neovim
    oh-my-posh

    # Go dev tools (were `go install` into ~/go/bin). Built with nixpkgs' Go,
    # which must stay on the same minor as mise's Go for gopls/staticcheck/dlv.
    gopls
    delve
    go-tools
    gomodifytags
    gotests
    impl
    go-swag
    actionlint

    # Rust: rustup itself (toolchains stay in ~/.rustup, managed by `rustup`)
    # and CLIs that were `cargo install`ed. sqlx-cli and cargo-tauri stay in
    # cargo: their version has to match each project's crate version.
    rustup
    git-cliff
    diesel-cli
    cargo-expand
    code-minimap
    cargo-shuttle

    # Nix tooling: formatter, language server (editors), linters (check.sh)
    nixfmt
    nixd
    statix
    deadnix
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.blex-mono
    nerd-fonts.departure-mono
    nerd-fonts.fantasque-sans-mono
    nerd-fonts.recursive-mono
    nerd-fonts.victor-mono
    maple-mono.NF
    atkinson-hyperlegible
  ];
}
