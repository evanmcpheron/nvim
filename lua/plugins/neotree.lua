return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
    "nvim-neo-tree/neo-tree.nvim",
  },
  filesystem = {
    filtered_items = {
      hide_by_name = { "package-lock.json", "node_modules", ".git" },
      hide_dotfiles = false,
      hide_gitignored = true,
    },
  },
}
