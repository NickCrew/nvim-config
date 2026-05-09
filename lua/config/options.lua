-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local g = vim.g -- Global
local opt = vim.opt -- Options

-- Paths
local home = os.getenv("HOME")
local cache = vim.fn.stdpath("cache")

-- Python path
g.python3_host_prog = home .. "/.virtualenvs/neovim/bin/python3"

opt.infercase = true -- "Smartcase" for completion
opt.hlsearch = true -- Highlight search results

opt.hidden = true -- Allow switching buffers with unsaved changes

opt.swapfile = false
opt.backup = true
opt.backupdir = cache .. "/backup"
opt.undodir = cache .. "/undo"
