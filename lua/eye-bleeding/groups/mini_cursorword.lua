local M = {}

M.url = "https://github.com/echasnovski/mini.cursorword"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniCursorword        = { bg = "#040506" },
    MiniCursorwordCurrent = { bg = "#040506" },
  }
end

return M
