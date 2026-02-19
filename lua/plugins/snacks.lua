return {
  {
    "folke/snacks.nvim",
    event = "VeryLazy",
    opts = {
      -- enable the parts we actually use
      bufdelete = { enabled = true },
      picker = { enabled = true },
      notifier = { enabled = true },
      input = { enabled = true },
      indent = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      words = { enabled = true },
    },
    keys = {
      {
        "<leader>n",
        function()
          -- picker-enabled history if available; fallback to notifier history
          if Snacks and Snacks.picker and Snacks.config and Snacks.config.picker and Snacks.config.picker.enabled then
            Snacks.picker.notifications()
          elseif Snacks and Snacks.notifier then
            Snacks.notifier.show_history()
          end
        end,
        desc = "Notifications",
      },
    },
  },
}
