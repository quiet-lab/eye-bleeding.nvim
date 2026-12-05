local M = {}

M.url = "https://github.com/folke/todo-comments.nvim"

-- A keyword of a comment (TODO, FIXME, ...) is colored text only: no background, no inversion.
-- The colors are those of the Tree-sitter `comment` groups (`@comment.error`, `@comment.warning`,
-- `@comment.todo`, `@comment.note` in `overrides.lua`), so a keyword looks the same whether the
-- parser or the plugin colors it. The plugin defines its groups with `hi def`: groups defined here
-- are not overwritten by it. Groups are named by the primary keyword of the plugin; the alternative
-- names (FIXME, BUG, WARNING, XXX, INFO, ...) share the group of their primary keyword.
local error, warning, todo, note = "#c81e1e", "#e86c00", "#00bab4", "#bababa"

---@type eye_bleeding.HighlightsFn
function M.get()
  local kinds = { FIX = error, TODO = todo, HACK = warning, WARN = warning, PERF = note, NOTE = note, TEST = note }
  local ret = {}
  for kw, color in pairs(kinds) do
    ret["TodoBg" .. kw] = { fg = color, bold = true }
    ret["TodoFg" .. kw] = { fg = color, bold = true }
    ret["TodoSign" .. kw] = { fg = color }
  end
  return ret
end

return M
