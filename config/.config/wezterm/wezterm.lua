local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Wayland native (no XWayland)
config.enable_wayland = true

-- Font — match kitty's 14pt
config.font_size = 14.0

return config
