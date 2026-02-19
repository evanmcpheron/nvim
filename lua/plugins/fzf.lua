return {
  -- Optional: FZF picker (fast, minimal). Requires `fzf` installed on your system.
  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      -- keep it lean; you can customize later with `:h fzf-lua`
      fzf_opts = { ["--ansi"] = "" },
      winopts = { preview = { default = "bat" } },
    },
  },
}
