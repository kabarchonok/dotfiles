local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Font Settings
config.font_size = 13
config.line_height = 1.2
config.font = wezterm.font("JetBrainsMono Nerd Font Mono")
config.color_scheme = "Gruvbox dark, soft (base16)"

-- Appearance
config.window_decorations = "RESIZE"
config.hide_tab_bar_if_only_one_tab = true
config.window_padding = {
	top = 0,
	right = 0,
	bottom = 0,
	left = 0,
}

-- Miscellaneous Settings
config.max_fps = 120
config.prefer_egl = true

return config
