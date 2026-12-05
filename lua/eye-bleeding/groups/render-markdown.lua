local Util = require("eye-bleeding.util")

local M = {}

M.url = "https://github.com/MeanderingProgrammer/render-markdown.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  local ret = {
    RenderMarkdownBullet    = {fg = c.orange}, -- horizontal rule
    RenderMarkdownCode      = { bg = c.bg_dark },
    RenderMarkdownDash      = {fg = c.orange}, -- horizontal rule
    RenderMarkdownTableHead = { fg = c.red},
    RenderMarkdownTableRow  = { fg = c.orange},
    RenderMarkdownCodeInline = "@markup.raw.markdown_inline"
  }
  for i, color in ipairs(c.rainbow) do
    -- bold level-2 heading keeps the former (darker) yellow
    local hc = i == 2 and "#a68c11" or i == 1 and "#0077af" or color
    ret["RenderMarkdownH" .. i .. "Bg"] = { bg = Util.blend_bg(hc, 0.1) }
    ret["RenderMarkdownH" .. i .. "Fg"] = { fg = hc, bold = true }
  end
  return ret
end

return M
