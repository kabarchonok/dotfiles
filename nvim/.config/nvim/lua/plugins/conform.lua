return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		-- Function to check if prettier config exists
		local function has_prettier_config(ctx)
			local found = vim.fs.find(function(name)
				return name:match("^%.prettierrc") or name:match("^prettier%.config%.")
			end, { path = ctx.filename, upward = true })
			return #found > 0
		end

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettierd", "prettier", stop_after_first = true },
				typescript = { "prettierd", "prettier", stop_after_first = true },
				javascriptreact = { "prettierd", "prettier", stop_after_first = true },
				typescriptreact = { "prettierd", "prettier", stop_after_first = true },
				vue = { "prettierd", "stylelint" },
				svelte = { "prettierd", "stylelint" },
				css = { "prettierd", "stylelint" },
				scss = { "prettierd", "stylelint" },
				less = { "prettierd", "stylelint" },
				html = { "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier", stop_after_first = true },
				jsonc = { "prettierd", "prettier", stop_after_first = true },
				yaml = { "prettierd", "prettier", stop_after_first = true },
				markdown = { "prettierd", "prettier", stop_after_first = true },
				graphql = { "prettierd", "prettier", stop_after_first = true },
				lua = { "stylua" },
			},

			formatters = {
				prettierd = {
					condition = has_prettier_config,
				},
				prettier = {
					condition = has_prettier_config,
				},
			},

			-- Auto-format on save
			format_on_save = {
				timeout_ms = 1000,
				lsp_format = "fallback",
			},
		})
	end,
}
