local Util = require("eye-bleeding.util")

-- Base colors of the project. Everything below them is derived with `Util.blend`.
local bg = "#000000"
local fg = "#bababa"
local blue = "#00aeff"
local cyan = "#00fafa"
local teal = "#00bab4"
local purple = "#cf69ff"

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
  comment        = "#666666",
  cyan           = cyan,
  dark3          = "#555555",
  dark5          = "#7a7a7a",
  fg             = fg,
  fg_dark        = Util.blend(fg, 0.8, bg),
  fg_gutter      = "#444444",
  green          = "#42b44a",
  green1         = Util.blend(teal, 0.75, fg),
  green2         = Util.blend(teal, 0.85, bg),
  magenta        = purple,
  magenta2       = Util.blend("#ff5999", 0.75, bg),
  orange         = "#ff8800",
  purple         = Util.blend(purple, 0.8, bg),
  red            = "#ff2b2b",
  red1           = "#ff0f0f",
  teal           = teal,
  terminal_black = "#4d4d4d",
  yellow         = "#b89c13",
  git = {
    add    = "#66b280",
    change = "#3d7bbd",
    delete = Util.blend("#ff2b2b", 0.9, bg),
  },
}
return ret
