-- Pull in the wezterm API
local wezterm = require("wezterm")
local act = wezterm.action
-- This will hold the configuration
local config = wezterm.config_builder()

config.font = wezterm.font("Fira Code")
config.harfbuzz_features = { "calt=1", "liga=1" }
config.font_size = 15

-- keep adding configuration options here
config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.color_scheme = "Catppuccin Macchiato"

config.window_background_opacity = 0.8
config.macos_window_background_blur = 10

-- config keys here --
config.keys = {
	{ key = "d", mods = "CMD", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	{ key = "d", mods = "CMD|SHIFT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "h", mods = "CMD", action = act.ActivatePaneDirection("Left") },
	{ key = "l", mods = "CMD", action = act.ActivatePaneDirection("Right") },
	{ key = "k", mods = "CMD", action = act.ActivatePaneDirection("Up") },
	{ key = "j", mods = "CMD", action = act.ActivatePaneDirection("Down") },
	{ key = "w", mods = "CMD", action = act.CloseCurrentPane({ confirm = true }) },
}

return config
