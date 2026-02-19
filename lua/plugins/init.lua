-- Plugin entrypoint for lazy.nvim
-- Tip: split plugins by concern. Each file returns a list of specs.
return {
  { import = "plugins.dashboard" },
  { import = "plugins.core" },
  { import = "plugins.ui" },
  { import = "plugins.snacks" },
  { import = "plugins.fzf" },
  { import = "plugins.telescope" },
  { import = "plugins.treesitter" },
  { import = "plugins.lsp" },
  { import = "plugins.completion" },
  { import = "plugins.formatting" },
  { import = "plugins.linting" },
  { import = "plugins.git" },

  -- Optional modules you can turn on:
  -- { import = "plugins.explorer" },
}
