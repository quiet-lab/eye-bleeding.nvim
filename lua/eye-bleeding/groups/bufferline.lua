local M = {}

M.url = "https://github.com/akinsho/bufferline.nvim"

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- Active tab background is the same as CursorLine; text colors and styles match
  -- what bufferline derives by default.
  local bg = "#030405"
  -- stylua: ignore
  local ret = {
    BufferLineBufferSelected             = { fg = c.fg, bg = bg, bold = true, italic = true },
    BufferLineNumbersSelected            = { fg = c.fg, bg = bg, bold = true, italic = true },
    BufferLineCloseButtonSelected        = { fg = c.fg, bg = bg },
    BufferLineDiagnosticSelected         = { fg = "#616161", bg = bg, bold = true, italic = true },
    BufferLineDuplicateSelected          = { fg = "#464646", bg = bg, italic = true },
    BufferLineModifiedSelected           = { fg = c.green, bg = bg },
    BufferLinePickSelected               = { fg = c.red, bg = bg, bold = true, italic = true },
    BufferLineSeparatorSelected          = { fg = c.black, bg = bg },
    BufferLineTabSelected                = { fg = c.blue, bg = bg },
    BufferLineTabSeparatorSelected       = { fg = c.black, bg = bg },
    BufferLineIndicatorSelected          = { fg = c.git.change, bg = bg },
    BufferLineErrorSelected              = { fg = c.red, bg = bg, sp = c.red, bold = true, italic = true },
    BufferLineErrorDiagnosticSelected    = { fg = "#6c1010", bg = bg, sp = "#6c1010", bold = true, italic = true },
    BufferLineWarningSelected            = { fg = c.yellow, bg = bg, sp = c.yellow, bold = true, italic = true },
    BufferLineWarningDiagnosticSelected  = { fg = "#7a670c", bg = bg, sp = "#7a670c", bold = true, italic = true },
    BufferLineInfoSelected               = { fg = c.teal, bg = bg, sp = c.teal, bold = true, italic = true },
    BufferLineInfoDiagnosticSelected     = { fg = "#006461", bg = bg, sp = "#006461", bold = true, italic = true },
    BufferLineHintSelected               = { fg = c.teal, bg = bg, sp = c.teal, bold = true, italic = true },
    BufferLineHintDiagnosticSelected     = { fg = "#006461", bg = bg, sp = "#006461", bold = true, italic = true },
  }

  -- File type icons: bufferline names them "BufferLine" .. <icon group> .. "Selected"
  -- and derives their background from its own computed table, so they need explicit groups.
  -- Foregrounds mirror the MiniIcons* groups (groups/mini_icons.lua).
  local icons = {
    Grey = c.fg, Purple = c.purple, Blue = c.blue, Azure = c.info, Cyan = c.teal,
    Green = c.green, Yellow = c.yellow, Orange = c.orange, Red = c.red,
  }
  for name, fg in pairs(icons) do
    ret["BufferLineMiniIcons" .. name .. "Selected"] = { fg = fg, bg = bg }
  end
  return ret
end

return M
