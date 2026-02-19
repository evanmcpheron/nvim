vim.uv = vim.uv or vim.loop

local M = {}

---@param opts? LeanVimConfig
function M.setup(opts)
  require("leanvim.config").setup(opts)
end

return M
