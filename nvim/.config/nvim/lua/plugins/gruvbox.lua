return {
	"ellisonleao/gruvbox.nvim",
	priority = 1000,
	config = function()
		require("gruvbox").setup({
			undercurl = true,
			underline = true,
			bold = true,
			italic = {
				strings = true,
				emphasis = true,
				comments = true,
				operators = false,
				folds = true,
			},
			strikethrough = true,
			invert_selection = false,
			invert_signs = false,
			invert_tabline = false,
			invert_intend_guides = false,
			inverse = true,
			contrast = "soft",
			palette_overrides = {
				-- Gruvbox dark, soft (base16) colors from WezTerm
				dark0_soft = "#32302f", -- base00
				dark0 = "#32302f", -- base00
				dark0_hard = "#1d2021", -- keeping original for hard contrast
				dark1 = "#3c3836", -- base01
				dark2 = "#504945", -- base02
				dark3 = "#665c54", -- base03
				dark4 = "#7c6f64", -- original

				gray = "#bdae93", -- base04

				light0_soft = "#fbf1c7", -- base07
				light0 = "#fbf1c7", -- base07
				light0_hard = "#f9f5d7", -- keeping original for hard contrast
				light1 = "#ebdbb2", -- base06
				light2 = "#d5c4a1", -- base05
				light3 = "#bdae93", -- base04
				light4 = "#a89984", -- original

				bright_red = "#fb4934", -- base08
				bright_green = "#b8bb26", -- base0B
				bright_yellow = "#fabd2f", -- base0A
				bright_blue = "#83a598", -- base0D
				bright_purple = "#d3869b", -- base0E
				bright_aqua = "#8ec07c", -- base0C
				bright_orange = "#fe8019", -- base09

				neutral_red = "#cc241d", -- original
				neutral_green = "#98971a", -- original
				neutral_yellow = "#d79921", -- original
				neutral_blue = "#458588", -- original
				neutral_purple = "#b16286", -- original
				neutral_aqua = "#689d6a", -- original
				neutral_orange = "#d65d0e", -- base0F

				faded_red = "#9d0006", -- original
				faded_green = "#79740e", -- original
				faded_yellow = "#b57614", -- original
				faded_blue = "#076678", -- original
				faded_purple = "#8f3f71", -- original
				faded_aqua = "#427b58", -- original
				faded_orange = "#af3a03", -- original
			},
			overrides = {},
			dim_inactive = false,
			transparent_mode = false,
		})
		vim.opt.termguicolors = true
		vim.cmd([[colorscheme gruvbox]])
	end,
}
