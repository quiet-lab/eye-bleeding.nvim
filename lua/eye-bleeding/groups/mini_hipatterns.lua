local M = {}

M.url = "https://github.com/echasnovski/mini.hipatterns"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniHipatternsFixme = { fg = "#c81e1e", bold = true },
    MiniHipatternsHack  = { fg = "#e86c00", bold = true },
    MiniHipatternsNote  = { fg = "#bababa", bold = true },
    MiniHipatternsTodo  = { fg = "#00bab4", bold = true },
  }
end

return M
