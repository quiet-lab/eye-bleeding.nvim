local Util = require("eye-bleeding.util")

-- Base colors of the project. Everything below them is derived with `Util.blend`.
local bg = "#000000"
local fg = "#a7a7a7"
local blue = "#009de6"
local cyan = "#00e1e1"
local teal = "#00a7a2"
local purple = "#ba5fe6"

---@class Palette
-- stylua: ignore
local ret = {
  bg             = bg,
  bg_dark        = "#0c0c0c", -- neutral grays above black
  bg_dark1       = "#060606",
  bg_highlight   = "#1c1c1c",
  blue           = blue,
  blue0          = Util.blend(blue, 0.7, bg),
  blue1          = Util.blend(cyan, 0.5, blue),
  blue2          = teal,
  blue5          = Util.blend(cyan, 0.75, fg),
  blue6          = Util.blend(cyan, 0.35, fg),
  blue7          = Util.blend(blue, 0.35, bg),
  comment        = "#5c5c5c",
  cyan           = cyan,
  dark3          = "#4d4d4d",
  dark5          = "#6e6e6e",
  fg             = fg,
  fg_dark        = Util.blend(fg, 0.8, bg),
  fg_gutter      = "#3d3d3d",
  green          = "#3ba243",
  green1         = Util.blend(teal, 0.75, fg),
  green2         = Util.blend(teal, 0.85, bg),
  magenta        = purple,
  magenta2       = Util.blend("#e6508a", 0.75, bg),
  orange         = "#e67a00",
  purple         = Util.blend(purple, 0.8, bg),
  red            = "#b41b1b",
  red1           = "#b41b1b",
  teal           = teal,
  terminal_black = "#454545",
  yellow         = "#ccad15",
  git = {
    add    = "#5ca073",
    change = "#376faa",
    delete = Util.blend("#b41b1b", 0.9, bg),
  },
}
return ret
