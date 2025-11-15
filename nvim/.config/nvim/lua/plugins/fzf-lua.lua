return {
	"ibhagwan/fzf-lua",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("fzf-lua").setup({
			"default",
			winopts = {
				height = 0.85,
				width = 0.80,
				row = 0.35,
				col = 0.50,
				border = "rounded",
				preview = {
					default = "builtin", -- Use builtin preview instead of bat
					border = "border",
					wrap = "nowrap",
					hidden = "nohidden",
					vertical = "down:70%", -- Preview at bottom, taking 45% of height
					layout = "vertical", -- Use vertical layout (files top, preview bottom)
					flip_columns = 120,
				},
			},
			files = {
				prompt = "Files❯ ",
				multiprocess = true,
				git_icons = true,
				file_icons = true,
				color_icons = true,
				-- Respect .gitignore
				cmd = "rg --files --hidden --follow --no-messages",
				-- Alternative: use fd if installed
				-- cmd = 'fd --type f --hidden --follow --exclude .git',
			},
			grep = {
				prompt = "Rg❯ ",
				input_prompt = "Grep For❯ ",
				-- Respect .gitignore and search hidden files
				rg_opts = "--line-number --no-heading --color=always --smart-case --max-columns=512 --hidden --follow --glob '!.git/'",
				-- Use VSCode-like formatter: filename first, then path
				formatter = "path.filename_first",
				-- Suppress warning about missing --column flag
				silent = true,
			},
		})

		-- Set up fzf-specific keybindings
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "fzf",
			callback = function()
				vim.keymap.set("t", "<C-j>", "<C-j>", { buffer = true, nowait = true, desc = "fzf navigate down" })
				vim.keymap.set("t", "<C-k>", "<C-k>", { buffer = true, nowait = true, desc = "fzf navigate up" })
			end,
		})
	end,
}
