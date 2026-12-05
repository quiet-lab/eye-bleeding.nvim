local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentBlanklineChar        = { fg = "#0d0d0d", nocombine = true },
    IndentBlanklineContextChar = { fg = "#5c5c5c", nocombine = true },
    IblIndent                  = { fg = "#0d0d0d", nocombine = true },
    IblScope                   = { fg = "#5c5c5c", nocombine = true },
  }
end

return M
