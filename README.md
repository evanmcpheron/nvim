# LeanVim

A minimal Neovim setup you can actually understand as a TypeScript dev.

What you get out of the box:
- lazy.nvim plugin manager
- LSP (mason + lspconfig) with TypeScript, ESLint, Lua, JSON, YAML, Bash
- Treesitter highlighting/indent
- Completion (nvim-cmp + LuaSnip)
- Formatting (conform.nvim) + optional mason-tool-installer
- Linting (nvim-lint) with eslint_d
- Telescope + basic keymaps
- Which-key, lualine, bufferline, gitsigns

What you *don't* get by default:
- A file explorer that auto-opens (you can enable Neo-tree if you want)

## Install

1. Back up your current config:
```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

2. Copy this repo into `~/.config/nvim`:
```bash
git clone <your-repo-url> ~/.config/nvim
```

3. Open Neovim:
```bash
nvim
```

Lazy will install plugins automatically.

## Keymaps

- Save: `Ctrl+s` (normal/insert/visual)
- Find files: `<leader>ff`
- Live grep: `<leader>fg`
- Buffers: `<leader>fb`
- Help: `<leader>fh`

## Enabling the file explorer (Neo-tree)

Uncomment this line in `lua/plugins/init.lua`:
```lua
-- { import = "plugins.explorer" },
```

Then run:
```vim
:Lazy sync
```

## Where to customize

- `lua/config/options.lua`
- `lua/config/keymaps.lua`
- `lua/config/autocmds.lua`
- `lua/plugins/*.lua`

If something feels too “framework-y”, delete it. This is your config.
