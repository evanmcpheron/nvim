return {
  "evanmcpheron/rocketlog.nvim",
  config = function()
    vim.notify("rocketlog local loaded")
    require("rocketlog").setup({})
  end,
}
