local M = {}

M.url = "https://github.com/vimwiki/vimwiki"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  local ret = {
    VimwikiLink = { fg = c.blue, bg = c.none },
    VimwikiHeaderChar = { fg = c.yellow, bg = c.none },
    VimwikiHR = { fg = c.yellow, bg = c.none },
    VimwikiList = { fg = c.orange, bg = c.none },
    VimwikiTag = { fg = c.green, bg = c.none },
    VimwikiMarkers = { fg = c.blue, bg = c.none },
  }
  for i, color in ipairs(c.rainbow) do
    -- bold level-2 heading keeps the former (darker) yellow
    local hc = i == 2 and "#a68c11" or i == 1 and "#0077af" or color
    ret["VimwikiHeader" .. i] = { fg = hc, bg = c.none, bold = true }
  end
  return ret
end

return M
