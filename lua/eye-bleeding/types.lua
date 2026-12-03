---@class eye_bleeding.Highlight: vim.api.keyset.highlight
---@field style? vim.api.keyset.highlight

---@alias eye_bleeding.Highlights table<string,eye_bleeding.Highlight|string>

---@alias eye_bleeding.HighlightsFn fun(colors: ColorScheme, opts:eye_bleeding.Config):eye_bleeding.Highlights

---@class eye_bleeding.Cache
---@field groups eye_bleeding.Highlights
---@field inputs table
