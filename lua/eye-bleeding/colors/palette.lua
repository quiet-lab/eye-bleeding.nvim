local Util = require("eye-bleeding.util")

-- Base colors of the project. Everything below them is derived with `Util.blend`.
local bg = "#000000"
local fg = "#828282"
local blue = "#007eb8"
local cyan = "#00b4b4"
local teal = "#008682"
local purple = "#954cb8"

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
  dark3          = "#323232",
  dark5          = "#464646",
  fg             = fg,
  fg_dark        = Util.blend(fg, 0.8, bg),
  fg_gutter      = "#272727",
  green          = "#2f8236",
  green1         = Util.blend(teal, 0.75, fg),
  green2         = Util.blend(teal, 0.85, bg),
  magenta        = purple,
  magenta2       = Util.blend("#b8406e", 0.75, bg),
  orange         = "#b86200",
  purple         = Util.blend(purple, 0.8, bg),
  red            = "#901616",
  red1           = "#901616",
  teal           = teal,
  terminal_black = "#2c2c2c",
  yellow         = "#a38a11",
  git = {
    add    = "#4a805c",
    change = "#2c5988",
    delete = Util.blend("#901616", 0.9, bg),
  },
}
return ret
