{ pkgs, ... }:
{
  imports = [ ./packages.nix ];

  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 6;
  system.primaryUser = "rayyanhunerkar";
  users.users.rayyanhunerkar.home = "/Users/rayyanhunerkar";

  # ── Lix ───────────────────────────────────────────────────────────────
  # nix-darwin manages the daemon and /etc/nix/nix.conf; Lix replaces CppNix.
  nix.enable = true;
  nix.package = pkgs.lixPackageSets.stable.lix;
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    trusted-users = [ "@admin" ];
    warn-dirty = false; # quiet "Git tree is dirty" on every rebuild
  };
  # Weekly dedupe and GC. Don't use auto-optimise-store: it corrupts the
  # store on macOS.
  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 30d";
  };

  # ── shell ─────────────────────────────────────────────────────────────
  # /etc/zshrc: keep Nix's PATH setup; ~/.zshrc owns compinit and the prompt
  programs.zsh = {
    enable = true;
    enableCompletion = false;
    enableBashCompletion = false;
    promptInit = "";
  };

  # /etc/zshenv rebuilds PATH from scratch for every shell, so Homebrew must be
  # in it. Otherwise only login shells get it (via ~/.zprofile), and a non-login
  # zsh (`exec zsh`, some tmux panes) loses oh-my-posh, eza, zoxide and the prompt.
  environment.systemPath = [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  # ── Homebrew (Brewfile stays the package list) ────────────────────────
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none"; # never "zap" until you trust it
    };
    extraConfig = builtins.readFile ../Brewfile;
  };

  # ── macOS settings ────────────────────────────────────────────────────
  system.defaults = {
    NSGlobalDomain = {
      ApplePressAndHoldEnabled = false;
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSAutomaticPeriodSubstitutionEnabled = false;
      AppleShowAllExtensions = true;
    };
    finder = {
      ShowPathbar = true;
      FXEnableExtensionChangeWarning = false;
    };
    CustomUserPreferences."com.apple.desktopservices" = {
      DSDontWriteNetworkStores = true;
      DSDontWriteUSBStores = true;
    };
  };

  # ── security: Touch ID sudo, firewall ─────────────────────────────────
  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true; # Touch ID inside tmux/zellij
  };
  networking.applicationFirewall = {
    enable = true;
    enableStealthMode = true;
  };
}
