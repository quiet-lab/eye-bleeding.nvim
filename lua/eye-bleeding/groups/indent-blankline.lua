local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentBlanklineChar        = { fg = "#070707", nocombine = true },
    IndentBlanklineContextChar = { fg = "#2e2e2e", nocombine = true },
    IblIndent                  = { fg = "#070707", nocombine = true },
    IblScope                   = { fg = "#2e2e2e", nocombine = true },
  }
end

return M
