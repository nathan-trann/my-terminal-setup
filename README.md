# Project Setup Guide

This repository contains two small configuration blobs that can help you get two common tools up and running quickly:

- **WezTerm** – a modern GPU‑accelerated terminal emulator.
- **Neovim** – an extensible, lightning‑fast text editor.

Both sections below provide *recipe‑style* instructions that are intentionally straightforward.  After following the steps you should be ready to start the tools with almost zero manual editing.

---

## 1. WezTerm

1. **Install prerequisites** (if you don’t already have them):
   ```bash
   brew install eza zoxide wezterm
   ```
   *`eza`* is a nicer `ls`; *`zoxide`* gives you a jump‑style `cd`.

2. **Add shell history configuration**
   Copy the contents of `history-config.md` into your shell rc file (`~/.zshrc` or `~/.bashrc`).
   ```bash
   # ~/.zshrc or ~/.bashrc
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

3. **Configure WezTerm**
   Create a file named `~/.wezterm.lua` and copy the content of `wezterm.lua.md` into it.
   ```bash
   cat wezterm.lua.md > ~/.wezterm.lua
   ```
   > **Tip:** If you want to tweak the layout or key bindings, simply edit `~/.wezterm.lua` – the script is pure Lua.

4. **Launch**
   ```bash
   wezterm
   ```
   You should see a terminal window with your chosen font, theme, and keybinds.

---

## 2. Neovim

1. **Create the config directory**
   ```bash
   mkdir -p ~/.config/nvim
   ```

2. **Copy the configuration files**
   * `init.lua` – The main entry point for Neovim.
   * `lazy-lock.json` – The lockfile for the `lazy.nvim` plugin manager.
   * Entire `lua/` directory – Hand‑coded Lua modules, plugin setup, etc.

   Copy them into `~/.config/nvim`: 
   ```bash
   cp init.lua ~/.config/nvim/
   cp lazy-lock.json ~/.config/nvim/
   cp -r lua ~/.config/nvim/
   ```

3. **Install Neovim** (if not already installed):
   ```bash
   brew install neovim
   ```

4. **Run Neovim**
   ```bash
   nvim
   ```
   The first run may take a few seconds as the plugin manager installs the listed plugins.

---

## Quick Recap

| Tool | Key File(s) | Command
|------|-------------|--------
| WezTerm | `~/.wezterm.lua` + shell history config | `wezterm`
| Neovim | `~/.config/nvim/init.lua`, `lazy-lock.json`, `lua/` | `nvim`

Enjoy your new, lightweight terminal and editor setup!
