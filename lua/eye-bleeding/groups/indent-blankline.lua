local M = {}

M.url = "https://github.com/lukas-reineke/indent-blankline.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  return {
    IndentBlanklineChar        = { fg = "#060606", nocombine = true },
    IndentBlanklineContextChar = { fg = "#252525", nocombine = true },
    IblIndent                  = { fg = "#060606", nocombine = true },
    IblScope                   = { fg = "#252525", nocombine = true },
  }
end

return M
