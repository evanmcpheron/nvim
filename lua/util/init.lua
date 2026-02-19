-- Utilities you can grow over time
local M = {}

-- Small helper to safely require a module
function M.safe_require(mod)
  local ok, m = pcall(require, mod)
  if ok then return m end
  return nil
end

return M
