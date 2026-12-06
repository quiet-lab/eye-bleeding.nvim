local M = {}

M.url = "https://github.com/echasnovski/mini.hipatterns"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    MiniHipatternsFixme = { fg = "#901616", bold = true },
    MiniHipatternsHack  = { fg = "#a74e00", bold = true },
    MiniHipatternsNote  = { fg = "#6b6b6b", bold = true },
    MiniHipatternsTodo  = { fg = "#008682", bold = true },
  }
end

return M
