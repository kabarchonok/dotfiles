return {
	"rachartier/tiny-code-action.nvim",
	dependencies = {
		{ "nvim-lua/plenary.nvim" },
		{ "ibhagwan/fzf-lua" },
	},
	event = "LspAttach",
	opts = {
		backend = "fzf-lua",

		-- Icons for different code action types
		signs = {
			quickfix = "󰁨",
			refactor = "󰛔",
			source = "󰘐",
			others = "󰀫",
		},

		-- Diff preview configuration
		diff = {
			enabled = true,
			border = "rounded",
			width_percent = 0.7,
			height_percent = 0.8,
			ignore_whitespace = false,
		},

		-- fzf-lua backend options
		backend_opts = {
			fzf_lua = {
				winopts = {
					height = 0.4,
					width = 0.5,
					border = "rounded",
					preview = {
						layout = "vertical",
						vertical = "down:50%",
					},
				},
			},
		},
	},

	config = function(_, opts)
		require("tiny-code-action").setup(opts)

		-- Keymap with error handling for preview failures
		vim.keymap.set({ "n", "x" }, "<leader>ca", function()
			local ok, err = pcall(require("tiny-code-action").code_action)
			if not ok then
				-- Fallback to standard LSP code action if preview fails
				vim.notify("Preview unavailable, using standard code action", vim.log.levels.INFO)
				vim.lsp.buf.code_action()
			end
		end, {
			noremap = true,
			silent = true,
			desc = "Code Action",
		})
	end,
}
