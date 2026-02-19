return {
  -- Formatter runner (Prettier, Stylua, etc.)
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
      },
      format_on_save = function(bufnr)
        -- You can add filetype guards here if needed
        return { timeout_ms = 2000, lsp_fallback = true }
      end,
    },
  },

  -- Optional: auto-install formatters/linters via mason-tool-installer
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = "VeryLazy",
    dependencies = { "mason.nvim" },
    opts = {
      ensure_installed = {
        "prettier",
        "stylua",
        "eslint_d",
      },
      auto_update = false,
      run_on_start = true,
    },
  },
}
