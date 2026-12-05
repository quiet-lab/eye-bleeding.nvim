local M = {}

M.url = "https://github.com/echasnovski/mini.cursorword"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniCursorword        = { bg = "#010203" },
    MiniCursorwordCurrent = { bg = "#010203" },
  }
end

return M
