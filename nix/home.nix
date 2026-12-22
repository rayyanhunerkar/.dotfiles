{ config, lib, ... }:
let
  dots = "${config.home.homeDirectory}/.dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dots}/${path}";
  configDirs = [
    "fastfetch"
    "kitty"
    "mise"
    "nvim"
    "obsidian"
    "oh-my-posh"
    "tmux"
    "zed"
    "zellij"
    "zsh"
  ];
in
{
  home.stateVersion = "25.11";

  xdg.configFile =
    lib.genAttrs configDirs (d: {
      source = link ".config/${d}";
    })
    // {
      "git/ignore".source = link ".config/git/ignore";
      "git/themes".source = link ".config/git/themes";
      "containers/containers.conf".source = link "containers/.config/containers/containers.conf";
    };

  home.file = {
    ".zshenv".source = link "zsh/.zshenv";
    ".zprofile".source = link "zsh/.zprofile";
    ".zshrc".source = link "zsh/.zshrc";
    ".zsh_plugins.txt".source = link "zsh/.zsh_plugins.txt";
    ".gitconfig".source = link "git/.gitconfig";
    ".gitconfig-work".source = link "git/.gitconfig-work";
  };
}
