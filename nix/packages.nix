# CLI tools from nixpkgs (moved from the Brewfile). GUI apps, Apple dev tools,
# fast-moving tools and tap-only formulae stay in the Brewfile.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # everyday CLI
    bat btop eza fd ripgrep jq tree wget aria2 pastel
    dive lazygit gh fastfetch zoxide direnv fzf

    # cloud and infra
    awscli2 azure-cli docker-compose go-migrate helmify
    nats-server natscli gogcli unbound
    # Nix's gcloud is read-only: `gcloud components install` fails, so add
    # components here and rebuild.
    (google-cloud-sdk.withExtraComponents (with google-cloud-sdk.components; [
      gke-gcloud-auth-plugin kubectl bq gsutil beta gcloud-crc32c
    ]))

    # media, documents, OCR
    ffmpeg-full # brew's ffmpeg has this codec set; plain `ffmpeg` has fewer
    pandoc poppler-utils tesseract
    llvmPackages_23.clang-tools # clang-format; default clang-tools is 21, brew was 23

    # terminal and editor (luarocks stays in brew)
    tmux zellij neovim oh-my-posh
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono nerd-fonts.blex-mono nerd-fonts.departure-mono
    nerd-fonts.fantasque-sans-mono nerd-fonts.recursive-mono nerd-fonts.victor-mono
    maple-mono.NF atkinson-hyperlegible
  ];
}
