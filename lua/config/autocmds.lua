-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Helper functions
local augroup = function(name)
  return vim.api.nvim_create_augroup("custom_" .. name, { clear = true })
end
local aucmd = vim.api.nvim_create_autocmd
local bufmap = vim.api.nvim_buf_set_keymap
local opts = { noremap = true, silent = true }

-- Autocommands
aucmd({ "TermOpen" }, {
  group = augroup("terminals"),
  callback = function()
    bufmap(0, "n", "<C-\\>", "ToggleTerm", opts)
    bufmap(0, "t", "<C-w>h", [[<C-\><C-n><C-W>h]], opts)
    bufmap(0, "t", "<C-w>j", [[<C-\><C-n><C-W>j]], opts)
    bufmap(0, "t", "<C-w>k", [[<C-\><C-n><C-W>k]], opts)
    bufmap(0, "t", "<C-w>l", [[<C-\><C-n><C-W>l]], opts)
    bufmap(0, "t", "<esc><esc>", [[<C-\><C-n>]], opts)
    bufmap(0, "t", "jk", [[<C-\><C-n>]], opts)
  end,
})
