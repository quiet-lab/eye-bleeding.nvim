local M = {}

M.url = "https://github.com/echasnovski/mini.cursorword"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniCursorword        = { bg = "#030405" },
    MiniCursorwordCurrent = { bg = "#030405" },
  }
end

return M
