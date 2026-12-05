local M = {}

M.url = "https://github.com/nvimdev/indentmini.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentLine                 = { fg = "#191919", nocombine = true },
    IndentLineCurrent          = { fg = "#5c5c5c", nocombine = true },
  }
end

return M
