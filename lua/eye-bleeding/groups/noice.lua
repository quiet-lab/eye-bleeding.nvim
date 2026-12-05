local Util = require("eye-bleeding.util")

local M = {}

M.url = "https://github.com/folke/noice.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  local ret = {
    NoiceCmdlineIconInput          = { fg = c.yellow },
    NoiceCmdlineIconLua            = { fg = c.blue1 },
    NoiceCmdlinePopupBorderInput   = { fg = c.yellow },
    NoiceCmdlinePopupBorderLua     = { fg = c.blue1 },
    NoiceCmdlinePopupTitleInput    = { fg = c.yellow },
    NoiceCmdlinePopupTitleLua      = { fg = c.blue1 },
    NoiceFormatLevelInfo           = Util.badge(c.info),
    NoiceFormatLevelWarn           = Util.badge(c.warning),
    NoiceFormatLevelError          = Util.badge(c.error),
    NoiceCompletionItemKindDefault = { fg = c.fg_dark, bg = c.none },
  }
  require("eye-bleeding.groups.kinds").kinds(ret, "NoiceCompletionItemKind%s")
  return ret
end

return M
