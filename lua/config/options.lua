-- Editor options (keep it boring and predictable)
local opt = vim.opt
local g = vim.g

g.mapleader = " "
g.maplocalleader = "\\"

g.leanvim_picker = "snacks" -- "snacks" | "telescope" | "fzf"
g.autoformat = true

-- Basics
opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = vim.env.SSH_CONNECTION and "" or "unnamedplus"
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Searching
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- Indents (2 spaces: matches most TS repos)
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true

-- UI/UX
opt.termguicolors = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.cursorline = true
opt.splitbelow = true
opt.splitright = true
opt.wrap = false

-- Faster updates
opt.updatetime = 200
opt.timeoutlen = 400

-- Diagnostics
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded" },
})
