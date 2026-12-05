local M = {}

M.url = "https://github.com/nvimdev/indentmini.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentLine                 = { fg = "#0d0d0d", nocombine = true },
    IndentLineCurrent          = { fg = "#5c5c5c", nocombine = true },
  }
end

return M
