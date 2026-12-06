local M = {}

M.url = "https://github.com/nvimdev/indentmini.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentLine                 = { fg = "#060606", nocombine = true },
    IndentLineCurrent          = { fg = "#252525", nocombine = true },
  }
end

return M
