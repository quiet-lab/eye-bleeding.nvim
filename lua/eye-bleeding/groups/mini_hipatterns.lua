local M = {}

M.url = "https://github.com/echasnovski/mini.hipatterns"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniHipatternsFixme = { fg = "#b41b1b", bold = true },
    MiniHipatternsHack  = { fg = "#d16100", bold = true },
    MiniHipatternsNote  = { fg = "#868686", bold = true },
    MiniHipatternsTodo  = { fg = "#00a7a2", bold = true },
  }
end

return M
