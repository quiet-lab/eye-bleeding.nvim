local M = {}

M.url = "https://github.com/nvimdev/indentmini.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentLine                 = { fg = "#070707", nocombine = true },
    IndentLineCurrent          = { fg = "#2e2e2e", nocombine = true },
  }
end

return M
