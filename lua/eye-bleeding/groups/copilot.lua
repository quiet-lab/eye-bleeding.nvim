local M = {}

M.url = "https://github.com/zbirenbaum/copilot.lua"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  local ret = {
    CopilotAnnotation = { fg = c.terminal_black },
    CopilotSuggestion = { fg = c.terminal_black },
  }
  return ret
end

return M
