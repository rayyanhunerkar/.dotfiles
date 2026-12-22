# fullmetal-alchemist — colors for tools that read env vars (fzf, bat, eza).
# Copied to ~/.config/zsh/current-theme.zsh by `set-theme`; sourced from .zshrc.

export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border=rounded \
  --color=bg+:#3b2e28,bg:-1,spinner:#c8323a,hl:#ff4d6d --color=fg:#7f7468,header:#ff4d6d,info:#e0a93f,pointer:#c8323a --color=marker:#8fae6a,fg+:#ece2d0,prompt:#e0a93f,hl+:#ff4d6d --color=border:#3b2e28,gutter:-1"

export BAT_THEME="gruvbox-dark"

# di=dir  ln=symlink  ex=executable  *.md etc. Uses eza's own key syntax.
export EZA_COLORS="di=38;2;159;176;189\
:ln=38;2;200;50;58\
:ex=38;2;143;174;106\
:da=38;2;127;116;104\
:uu=38;2;127;116;104\
:gu=38;2;127;116;104"
