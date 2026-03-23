return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "main",
    cmd = "CopilotChat",
    opts = function()
      local user = vim.env.USER or "User"
      user = user:sub(1, 1):upper() .. user:sub(2)
      return {
        auto_insert_mode = true,
        headers = {
          user = "  " .. user .. " ",
          assistant = "  Copilot ",
          tool = "󰊳  Tool ",
        },
        window = {
          width = 0.4,
        },
      }
    end,
    keys = {
      { "<c-s>", "<CR>", ft = "copilot-chat", desc = "Submit Prompt", remap = true },
      { "<leader>a", "", desc = "+ai", mode = { "n", "x" } },
      {
        "<leader>aa",
        function()
          return require("CopilotChat").toggle()
        end,
        desc = "Toggle (CopilotChat)",
        mode = { "n", "x" },
      },
      {
        "<leader>ax",
        function()
          return require("CopilotChat").reset()
        end,
        desc = "Clear (CopilotChat)",
        mode = { "n", "x" },
      },
      {
        "<leader>aq",
        function()
          vim.ui.input({
            prompt = "Quick Chat: ",
          }, function(input)
            if input ~= "" then
              require("CopilotChat").ask(input)
            end
          end)
        end,
        desc = "Quick Chat (CopilotChat)",
        mode = { "n", "x" },
      },
      {
        "<leader>ap",
        function()
          require("CopilotChat").select_prompt()
        end,
        desc = "Prompt Actions (CopilotChat)",
        mode = { "n", "x" },
      },
      { "<leader>ac", ":CopilotChat<CR>", mode = "n", desc = "Open Chat (CopilotChat)" },
      { "<leader>ae", ":CopilotChatExaplain<CR>", mode = "v", desc = "Explain Code (CopilotChat)" },
      { "<leader>ar", ":CopilotChatReview<CR>", mode = "v", desc = "Review Code (CopilotChat)" },
      { "<leader>af", ":CopilotChatFix<CR>", mode = "v", desc = "Fix Code (CopilotChat)" },
      { "<leader>ao", ":CopilotChatOptimize<CR>", mode = "v", desc = "Optimize Code (CopilotChat)" },
      { "<leader>ad", ":CopilotChatDoc<CR>", mode = "v", desc = "Document Code (CopilotChat)" },
      { "<leader>at", ":CopilotChatTest<CR>", mode = "v", desc = "Generate Tests (CopilotChat)" },
      { "<leader>am", ":CopilotChatCommit<CR>", mode = "v", desc = "Generate Commit Message (CopilotChat)" },
      { "<leader>as", ":CopilotChatCommit<CR>", mode = "n", desc = "Generate Commit Message (CopilotChat)" },
      { "<leader>al", ":CopilotChatCode<CR>", mode = "v", desc = "Generate Code (CopilotChat)" },
    },
    config = function(_, opts)
      local chat = require("CopilotChat")

      vim.api.nvim_create_autocmd("BufEnter", {
        pattern = "copilot-chat",
        callback = function()
          vim.opt_local.relativenumber = false
          vim.opt_local.number = false
        end,
      })

      chat.setup(opts)
    end,
  },

  -- Edgy integration
  {
    "folke/edgy.nvim",
    optional = true,
    opts = function(_, opts)
      opts.right = opts.right or {}
      table.insert(opts.right, {
        ft = "copilot-chat",
        title = "Copilot Chat",
        size = { width = 50 },
      })
    end,
  },

  -- Blink integration
  {
    "saghen/blink.cmp",
    optional = true,
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      sources = {
        providers = {
          path = {
            -- Path sources triggered by "/" interfere with CopilotChat commands
            enabled = function()
              return vim.bo.filetype ~= "copilot-chat"
            end,
          },
        },
      },
    },
  },
}
