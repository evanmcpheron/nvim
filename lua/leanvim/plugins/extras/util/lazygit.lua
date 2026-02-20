return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      {
        "<leader>gg",
        function()
          local Terminal = require("toggleterm.terminal").Terminal

          -- keep one instance around
          if not _G.__lazygit_term then
            _G.__lazygit_term = Terminal:new({
              cmd = "lazygit",
              dir = "git_dir",
              direction = "float",
              hidden = true,
              float_opts = {
                border = "curved",
              },
            })
          end

          _G.__lazygit_term:toggle()
        end,
        desc = "LazyGit",
      },
    },
    opts = {
      direction = "float",
    },
  },
}
