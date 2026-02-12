-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
map({ "n", "i", "v", "t" }, "<A-q>", "<cmd>qa<cr>", { desc = "Quit all" })

map({ "i", "v" }, "<C-s>", "<Esc>:update<CR>", { noremap = true, silent = true, desc = "Update + Normal" })
