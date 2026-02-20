return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = true,
    build = ":TSUpdate",
    opts = {},
  },
  {
    "gorbit99/codewindow.nvim",
    dependency = "nvim-treesitter/nvim-treesitter",
    event = "VeryLazy",
    config = function()
      local codewindow = require("codewindow")

      codewindow.setup({
        auto_enable = true,
        use_treesitter = true,
        exclude_filetypes = {
          "help",
          "lazy",
          "mason",
          "NvimTree",
          "neo-tree",
          "snacks_dashboard",
          "dashboard",
          "starter",
          "alpha",
          "TelescopePrompt",
          "terminal",
          "toggleterm",
          "qf",
        },

        -- Keep it from trying to render massive files
        max_lines = 5000,

        -- Sizing
        minimap_width = 14, -- start here; 12-16 usually feels good
        width_multiplier = 4,

        -- Features
        use_lsp = true,
        use_git = true,

        -- Better viewport visibility
        show_cursor = true,
        screen_bounds = "background", -- "background" is easier to see than "lines"

        -- Window behavior
        window_border = "rounded",
        relative = "win",
        z_index = 20,

        -- Update events (defaults + write)
        events = { "TextChanged", "InsertLeave", "DiagnosticChanged", "FileWritePost" },

        -- Optional: don't show in terminal buffers
        active_in_terminals = false,
      })

      -- Custom keymaps (I prefer these over the plugin defaults)
      vim.keymap.set("n", "<leader>mm", codewindow.toggle_minimap, { desc = "Toggle Minimap" })
      vim.keymap.set("n", "<leader>mf", codewindow.toggle_focus, { desc = "Focus Minimap" })
      vim.keymap.set("n", "<leader>mo", codewindow.open_minimap, { desc = "Open Minimap" })
      vim.keymap.set("n", "<leader>mc", codewindow.close_minimap, { desc = "Close Minimap" })

      -- Optional but highly recommended: make it look better with your colorscheme
      vim.api.nvim_set_hl(0, "CodewindowBorder", { link = "FloatBorder" })
      vim.api.nvim_set_hl(0, "CodewindowBackground", { link = "NormalFloat" })
      vim.api.nvim_set_hl(0, "CodewindowBoundsBackground", { link = "Visual" })

      -- Diagnostic dots
      vim.api.nvim_set_hl(0, "CodewindowWarn", { link = "DiagnosticWarn" })
      vim.api.nvim_set_hl(0, "CodewindowError", { link = "DiagnosticError" })

      -- Git signs
      vim.api.nvim_set_hl(0, "CodewindowAddition", { link = "DiffAdd" })
      vim.api.nvim_set_hl(0, "CodewindowDeletion", { link = "DiffDelete" })

      -- Viewport/cursor lines
      vim.api.nvim_set_hl(0, "CodewindowUnderline", { link = "CursorLineNr" })
    end,
  },
}
