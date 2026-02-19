return {
  {
    "echasnovski/mini.starter",
    version = false,
    lazy = false,
    event = "VimEnter",
    config = function()
      local starter = require("mini.starter")

      -- ---------- Logo ----------
      local logo_lines = {
        " ██╗     ███████╗ █████╗ ███╗   ██╗██╗   ██╗██╗███╗   ███╗",
        " ██║     ██╔════╝██╔══██╗████╗  ██║██║   ██║██║████╗ ████║",
        " ██║     █████╗  ███████║██╔██╗ ██║██║   ██║██║██╔████╔██║",
        " ██║     ██╔══╝  ██╔══██║██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
        " ██████╗ ███████╗██║  ██║██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
        " ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
        "",
        "              LeanVim — your vim, your rules.",
      }

      local logo = table.concat(logo_lines, "\n")

      -- ---------- Helpers ----------
      local function safe_system(cmd)
        local ok, out = pcall(vim.fn.systemlist, cmd)
        if not ok or type(out) ~= "table" or #out == 0 then
          return nil
        end
        if vim.v.shell_error ~= 0 then
          return nil
        end
        return out[1]
      end

      local function get_git_root()
        return safe_system({ "git", "rev-parse", "--show-toplevel" })
      end

      local function get_git_branch()
        local branch = safe_system({ "git", "rev-parse", "--abbrev-ref", "HEAD" })
        if not branch or branch == "HEAD" then
          return nil
        end
        return branch
      end

      local function get_project_root()
        return get_git_root() or vim.fn.getcwd()
      end

      local function get_lsp_names()
        -- On the starter buffer this is usually empty; that's fine.
        local bufnr = vim.api.nvim_get_current_buf()
        local clients = vim.lsp.get_clients({ bufnr = bufnr })
        if not clients or #clients == 0 then
          return nil
        end
        local names = {}
        for _, c in ipairs(clients) do
          names[#names + 1] = c.name
        end
        table.sort(names)
        return table.concat(names, ", ")
      end

      local function get_lazy_plugin_count()
        local ok, lazy = pcall(require, "lazy")
        if not ok then
          return nil
        end
        local stats = (lazy.stats and lazy.stats()) or nil
        if not stats then
          return nil
        end
        return tostring(stats.count or "")
      end

      local function meta_lines()
        local v = vim.version()
        local nvim = ("NVIM %d.%d.%d"):format(v.major, v.minor, v.patch)

        local root = get_project_root()
        local display_root = vim.fn.fnamemodify(root, ":~")
          if #display_root > 50 then
            display_root = vim.fn.pathshorten(display_root)
          end
        local lsp = get_lsp_names()
        local branch = get_git_branch()
        local plugins = get_lazy_plugin_count()

        local lines = {
          ("%s"):format(nvim),
          "",
          ("%s"):format(display_root),
        }

        if branch then
          lines[#lines + 1] = (" %s"):format(branch)
        end

        if lsp then
          lines[#lines + 1] = ("LSP: %s"):format(lsp)
        end

        if plugins and plugins ~= "" then
          lines[#lines + 1] = ("Plugins: %s"):format(plugins)
        end

        return lines
      end

      local function build_footer()
        return table.concat(meta_lines(), "\n")
      end

      -- ---------- Actions ----------
      -- These assume Telescope exists. If you use Snacks picker or fzf-lua, swap these commands.
      local function actions_items()
        local raw = {
          { icon = " ", key = "f", desc = "Find file", action = "<Cmd>Telescope find_files<CR>" },
          { icon = " ", key = "g", desc = "Live grep", action = "<Cmd>Telescope live_grep<CR>" },
          { icon = " ", key = "r", desc = "Recent files", action = "<Cmd>Telescope oldfiles<CR>" },
          { icon = " ", key = "c", desc = "Config", action = "<Cmd>edit " .. vim.fn.stdpath("config") .. "<CR>" },
          { icon = "󰒲 ", key = "l", desc = "Lazy (plugins)", action = "<Cmd>Lazy<CR>" },
          { icon = " ", key = "m", desc = "Mason (tools)", action = "<Cmd>Mason<CR>" },
          { icon = " ", key = "q", desc = "Quit", action = "<Cmd>qa<CR>" },
        }

        local items = {}
        for _, it in ipairs(raw) do
          items[#items + 1] = {
            name = string.format("%s[%s] %s", it.icon or "", it.key or " ", it.desc or ""),
            action = it.action,
            section = "Actions",
          }
        end
        return items, raw
      end

      -- ---------- Setup ----------
      local items, raw = actions_items()

      starter.setup({
        header = logo,

        items = {
          starter.sections.recent_files(8, true),
          items,
        },

        footer = build_footer(),

        content_hooks = {
          starter.gen_hook.adding_bullet("→ "),
          starter.gen_hook.aligning("center", "center"),
        },
      })

      -- ---------- Autocmds ----------
      vim.api.nvim_create_autocmd("User", {
        pattern = "MiniStarterOpened",
        callback = function()

          for _, it in ipairs(raw) do
            vim.keymap.set("n", it.key, it.action, {
              buffer = vim.api.nvim_get_current_buf(),
              nowait = true,
              silent = true,
              desc = "Dashboard: " .. it.desc,
            })
          end

          -- Hide tabline
          vim.opt.showtabline = 0

          -- Make starter buffer not show up in bufferline
          local buf = vim.api.nvim_get_current_buf()
          vim.bo[buf].buflisted = false
          vim.bo[buf].buftype = "nofile"
          vim.bo[buf].bufhidden = "wipe"
          vim.bo[buf].swapfile = false

          -- Update footer (time/branch/etc.) and refresh UI
          starter.config.footer = build_footer()
          pcall(starter.refresh)
        end,
      })

      vim.api.nvim_create_autocmd("User", {
        pattern = "MiniStarterClosed",
        callback = function()
          _G.LeanVim.print("TESTING")
          vim.opt.showtabline = 2
        end,
      })
    end,
  },
}

