local Util = require("eye-bleeding.util")

local M = {}

M.url = "https://github.com/stevearc/aerial.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  local ret = {
    AerialNormal = { fg = c.fg, bg = c.none },
    AerialGuide  = { fg = c.fg_gutter },
    AerialLine   = { fg = c.dark3, bg = Util.blend_bg(c.blue7, 0.1) },
  }
  require("eye-bleeding.groups.kinds").kinds(ret, "Aerial%sIcon")
  return ret
end

return M
