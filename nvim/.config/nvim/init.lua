-- Initialize fnm for Node.js version management
local function setup_fnm()
  if vim.fn.executable('fnm') ~= 1 then
    return
  end

  -- Get project root (where .node-version file is located)
  local node_version_file = vim.fn.findfile('.node-version', '.;')
  if node_version_file == '' then
    return
  end

  -- Read the required Node version
  local version = vim.fn.readfile(node_version_file)[1]
  if version then
    version = version:gsub('^v', ''):gsub('%s+', '')
    local fnm_dir = vim.fn.expand('~/.local/share/fnm')
    local node_path = fnm_dir .. '/node-versions/v' .. version .. '/installation/bin'

    -- Check if this version exists and prepend to PATH
    if vim.fn.isdirectory(node_path) == 1 then
      vim.env.PATH = node_path .. ':' .. vim.env.PATH
    end
  end
end

setup_fnm()

require('core.options')   -- Basic Vim settings
require('core.keymaps')   -- Custom keybindings

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",  
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup('plugins')
require('lsp')
