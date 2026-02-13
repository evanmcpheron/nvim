-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
local top_pad = 8
local bottom_pad = 20

vim.opt.scrolloff = bottom_pad

vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "WinScrolled" }, {
  callback = function()
    local win = 0
    local cursor = vim.api.nvim_win_get_cursor(win)[1]
    local topline = vim.fn.line("w0")
    local desired = bottom_pad

    -- If cursor is within top_pad of the top of the window, increase scrolloff
    if cursor - topline < top_pad then
      desired = top_pad
    end

    if vim.wo.scrolloff ~= desired then
      vim.wo.scrolloff = desired
    end
  end,
})
