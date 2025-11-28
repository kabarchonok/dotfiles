-- Custom keymaps

-- Set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- nvim-tree toggle
vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { noremap = true, silent = true, desc = "Toggle file explorer" })

-- Better window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, silent = true, desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true, silent = true, desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true, silent = true, desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, silent = true, desc = "Move to right window" })

-- Stay in indent mode
vim.keymap.set("v", "<", "<gv", { noremap = true, silent = true })
vim.keymap.set("v", ">", ">gv", { noremap = true, silent = true })

-- fzf-lua fuzzy finder keymaps
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<CR>", { desc = "Find buffers" })
vim.keymap.set("n", "<leader>fh", "<cmd>FzfLua help_tags<CR>", { desc = "Help tags" })
vim.keymap.set("n", "<leader>fo", "<cmd>FzfLua oldfiles<CR>", { desc = "Recent files" })
vim.keymap.set("n", "<leader>fw", "<cmd>FzfLua grep_cword<CR>", { desc = "Grep word under cursor" })
vim.keymap.set("n", "<leader>fF", function()
	require("fzf-lua").live_grep({
		rg_opts = "--line-number --no-heading --color=always --smart-case --max-columns=512 --hidden --follow --glob '!.git/' --fixed-strings",
		prompt = "Literal❯ ",
		formatter = "path.filename_first",
	})
end, { desc = "Literal search (no regex)" })

vim.keymap.set("n", "<leader>fc", function()
	local current_file = vim.fn.expand("%:p")
	if current_file == "" or vim.bo.buftype ~= "" then
		print("No file in current buffer")
		return
	end
	require("fzf-lua").files({ cwd = vim.fn.expand("%:p:h") })
end, { desc = "Find files in current directory" })

vim.keymap.set("n", "<leader>fC", function()
	local current_file = vim.fn.expand("%:p")
	if current_file == "" or vim.bo.buftype ~= "" then
		print("No file in current buffer")
		return
	end
	require("fzf-lua").live_grep({ cwd = vim.fn.expand("%:p:h") })
end, { desc = "Grep in current directory" })

vim.keymap.set({ "n", "x" }, "<leader>ca", function()
	require("tiny-code-action").code_action()
end, { noremap = true, silent = true })
