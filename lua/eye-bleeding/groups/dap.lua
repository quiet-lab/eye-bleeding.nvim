local Util = require("eye-bleeding.util")

local M = {}

M.url = "https://github.com/mfussenegger/nvim-dap"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    DapStoppedLine = { bg = Util.blend_bg(c.warning, 0.1) }, -- Used for "Warning" diagnostic virtual text
  }
end

return M
