local Util = require("eye-bleeding.util")

local M = {}

M.url = "https://github.com/saecki/crates.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- crates.nvim links these popup groups to DiagnosticVirtualText*, which is virtual text only
  -- stylua: ignore
  return {
    CratesNvimPopupPreRelease = Util.badge(c.warning),
    CratesNvimPopupYanked     = Util.badge(c.error),
  }
end

return M
