-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.api.nvim_set_keymap

local opts = { noremap = true, silent = true }

map("n", "N", "Nzz", opts) -- Center cursor on N
map("n", "n", "nzz", opts) -- Center cursor on n
map("n", "<leader>,", "<cmd>noh<cr>", opts) -- Disable search highlights
map("n", "<C-s>", ":w<cr>", opts) -- Save
map("n", "<C-s><C-s>", ":wa<cr>", opts) -- Save all
map("n", "<C-s><C-a>", ":qa!<cr>", opts) -- Quit all without saving
map("n", "<leader><tab>", "<cmd>b#<cr>", opts) -- Go to last buffer
