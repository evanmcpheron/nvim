return {
  -- Colorscheme (pick one; tokyonight is a sensible default)
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = { style = "night" },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight")
    end,
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        globalstatus = true,
        section_separators = "",
        component_separators = "",
      },
    },
  },

  -- Buffers as tabs
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        show_buffer_close_icons = false,
        show_close_icon = false,

        custom_filter = function(bufnr)
          if vim.bo[bufnr].filetype == "ministarter" then
            return false
          end
          if vim.api.nvim_buf_get_name(bufnr) == "" then
            return false
          end
          return true
        end,
      },
    },
  },

  -- Comments (gcc, gc)
  { "numToStr/Comment.nvim", event = "VeryLazy", opts = {} },

  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    event = "VeryLazy",
    main = "ibl",
    opts = {},
  },
}
