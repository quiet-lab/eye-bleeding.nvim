local M = {}

M.url = "https://github.com/echasnovski/mini.jump"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniJump             = { bg = c.magenta2, fg = "#b8b8b8" },
    MiniJump2dDim        = "Comment",
    MiniJump2dSpot       = { fg = c.magenta2, bold = true, nocombine = true },
    MiniJump2dSpotAhead  = { fg = c.hint, bg = c.bg_dark, nocombine = true },
    MiniJump2dSpotUnique = { fg = c.orange, bold = true, nocombine = true },
  }
end

return M
