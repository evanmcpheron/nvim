return {
  { "nvim-lua/plenary.nvim", lazy = true },
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- WhichKey shows available keybinds after you hit <leader>
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
    },
  },

  -- Better input/select UIs (used by some plugins)
  {
    "stevearc/dressing.nvim",
    event = "VeryLazy",
    opts = {},
  },
}
