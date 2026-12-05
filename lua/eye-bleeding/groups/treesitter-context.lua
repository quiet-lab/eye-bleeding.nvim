local M = {}

M.url = "https://github.com/nvim-treesitter/nvim-treesitter-context"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    TreesitterContext           = { bg = "#030405" }, -- same background as WinBar
    TreesitterContextLineNumber = { fg = c.fg_gutter, bg = "#030405" }, -- same background as WinBar
  }
end

return M
