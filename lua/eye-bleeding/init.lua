local config = require("eye-bleeding.config")

local M = {}

---@param opts? eye_bleeding.Config
function M.load(opts)
  opts = require("eye-bleeding.config").extend(opts)
  vim.o.background = "dark"
  return require("eye-bleeding.theme").setup(opts)
end

M.setup = config.setup

return M
