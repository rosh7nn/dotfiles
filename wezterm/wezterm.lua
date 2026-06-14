-- ~/.config/wezterm/wezterm.lua
local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.color_scheme = 'Catppuccin Mocha'

config.font = wezterm.font('JetBrainsMono Nerd Font', { weight = 'Bold' })
config.font_size = 18

-- macOS traffic lights + resize handle
config.window_decorations = "TITLE | RESIZE"

-- Real blur + transparency (works on every 2024-2025 build)
config.window_background_opacity = 0.93
config.macos_window_background_blur = 35

-- Your exact size
config.initial_cols = 100
config.initial_rows = 28

-- Your exact padding (30 all around, exactly as you wanted)
config.window_padding = {
  left   = 30,
  right  = 30,
  top    = 30,
  bottom = 30,
}

-- Clean look
config.enable_tab_bar = false

-- Instant quit, no questions
config.window_close_confirmation = "NeverPrompt"

-- Cmd + / – / 0 for font size (keep or delete, up to you)
config.keys = {
  { key = '=', mods = 'CMD', action = wezterm.action.IncreaseFontSize },
  { key = '-', mods = 'CMD', action = wezterm.action.DecreaseFontSize },
  { key = '0', mods = 'CMD', action = wezterm.action.ResetFontSize },
}

return config