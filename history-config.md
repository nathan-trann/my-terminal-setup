## Install necessary package

Install `eza` and `zoxide` via `brew` or similar package manager first

## `.zshrc` or `.bashrc` setup

Put these lines into `.zshrc` or `.bashrc`

```zsh
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

alias ls="eza --icons=always"

# ---- Zoxide (better cd) ----
eval "$(zoxide init zsh)"

alias cd="z"
```

## Wezterm Configurations

Install wezterm then copy the content of `wezterm.lua` into your `.wezterm.lua`, which can be created in the root directory.
