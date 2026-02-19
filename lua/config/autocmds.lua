-- Autocommands
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

local group = augroup("LeanVim", { clear = true })

-- Highlight yanks
autocmd("TextYankPost", {
  group = group,
  callback = function() vim.highlight.on_yank({ timeout = 120 }) end,
})

-- Format on save (conform.nvim)
autocmd("BufWritePre", {
  group = group,
  callback = function()
    -- Only run if conform is available
    local ok, conform = pcall(require, "conform")
    if ok then
      conform.format({ timeout_ms = 2000, lsp_fallback = true })
    end
  end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    -- If we started with a directory (e.g. `nvim .`), Neovim opens it as a buffer.
    -- Replace that view with the starter dashboard.
    local buf = vim.api.nvim_get_current_buf()
    local name = vim.api.nvim_buf_get_name(buf)
    local is_dir = (name ~= "") and (vim.fn.isdirectory(name) == 1)

    if is_dir then
      -- wipe the dir buffer so it doesn't hang around
      pcall(vim.api.nvim_buf_delete, buf, { force = true })
      -- open the dashboard
      vim.schedule(function()
        pcall(vim.cmd, "lua require('mini.starter').open()")
      end)
    end
  end,
}) 

-- Make MiniStarter behave like a splash screen (not a real buffer)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "ministarter",
  callback = function(ev)
    local b = ev.buf
    vim.bo[b].buflisted = false
    vim.bo[b].buftype = "nofile"
    vim.bo[b].bufhidden = "wipe"
    vim.bo[b].swapfile = false
    vim.bo[b].modifiable = false
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    -- Don’t delete if we're currently in the starter
    if vim.bo.filetype == "ministarter" then
      return
    end

    -- Only delete after you actually enter a real file buffer
    if vim.bo.buftype ~= "" then
      return
    end
    if vim.api.nvim_buf_get_name(0) == "" then
      return
    end

    for _, b in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(b) and vim.bo[b].filetype == "ministarter" then
        pcall(vim.api.nvim_buf_delete, b, { force = true })
      end
    end
  end,
})


