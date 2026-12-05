local Util = require("eye-bleeding.util")

local M = {}

---@type eye_bleeding.HighlightsFn
function M.get(c, opts)
  -- stylua: ignore
  local ret = {
    ["@annotation"]                 = "PreProc",
    ["@attribute"]                  = "PreProc",
    ["@boolean"]                    = "Boolean",
    ["@character"]                  = "Character",
    ["@character.printf"]           = "SpecialChar",
    ["@character.special"]          = { fg = c.blue1, nocombine = true }, -- the bold of @operator/@punctuation must not leak in (format specifiers)
    ["@comment"]                    = "Comment",
    ["@comment.documentation"]      = { fg = c.comment, style = opts.styles.comments, nocombine = true },
    ["@comment.error"]              = { fg = c.error },
    ["@comment.hint"]               = { fg = c.hint },
    ["@comment.info"]               = { fg = c.info },
    ["@comment.note"]               = { fg = c.hint },
    ["@comment.todo"]               = { fg = c.todo },
    ["@comment.warning"]            = { fg = c.warning },
    ["@constant"]                   = "Constant",
    ["@constant.builtin"]           = "Special",
    ["@constant.macro"]             = "Define",
    ["@constructor"]                = { fg = c.magenta }, -- For constructor calls and definitions: `= { }` in Lua, and Java constructors.
    -- queries/python/highlights.scm: special methods and attributes
    ["@function.builtin.dunder"]    = { fg = "#358f3b", bold = true, nocombine = true }, -- declaration
    ["@function.builtin.dunder.call"] = { fg = "#358f3b", bold = true, italic = true, nocombine = true }, -- call
    ["@variable.builtin.dunder"]    = { fg = "#868686", bold = true, nocombine = true }, -- other uses, special attributes
    ["@constructor.lua"]            = { fg = c.magenta }, -- braces of tables, not class calls
    ["@constructor.tsx"]            = { fg = c.blue1 },
    ["@diff.delta"]                 = "DiffChange",
    ["@diff.minus"]                 = "DiffDelete",
    ["@diff.plus"]                  = "DiffAdd",
    ["@function"]                   = "Function",
    ["@function.builtin"]           = "Special",
    ["@function.call"]              = "@function",
    ["@function.macro"]             = "Macro",
    ["@function.method"]            = "Function",
    ["@function.method.call"]       = "@function.method",
    ["@keyword"]                    = { fg = c.purple, style = opts.styles.keywords }, -- For keywords that don't fall in previous categories.
    ["@keyword.conditional"]        = "Conditional",
    ["@keyword.coroutine"]          = "@keyword",
    ["@keyword.debug"]              = "Debug",
    ["@keyword.directive"]          = "PreProc",
    ["@keyword.directive.define"]   = "Define",
    ["@keyword.exception"]          = "Exception",
    ["@keyword.function"]           = { fg = c.magenta, style = opts.styles.functions }, -- For keywords used to define a function.
    ["@keyword.import"]             = "Include",
    ["@keyword.operator"]           = "@operator",
    ["@keyword.repeat"]             = "Repeat",
    ["@keyword.return"]             = "@keyword",
    ["@keyword.storage"]            = "StorageClass",
    ["@label"]                      = { fg = c.blue }, -- For labels: `label:` in C and `:label:` in Lua.
    ["@markup"]                     = "@none",
    ["@markup.emphasis"]            = { italic = true },
    ["@markup.environment"]         = "Macro",
    ["@markup.environment.name"]    = "Type",
    ["@markup.heading"]             = "Title",
    ["@markup.italic"]              = { italic = true },
    ["@markup.link"]                = { fg = c.teal },
    ["@markup.link.label"]          = "SpecialChar",
    ["@markup.link.label.symbol"]   = "Identifier",
    ["@markup.link.url"]            = "Underlined",
    ["@markup.list"]                = { fg = c.blue5 }, -- For special punctutation that does not fall in the categories before.
    ["@markup.list.checked"]        = { fg = c.green1 }, -- For brackets and parens.
    ["@markup.list.markdown"]       = { fg = c.orange, bold = true },
    ["@markup.list.unchecked"]      = { fg = c.blue }, -- For brackets and parens.
    ["@markup.math"]                = "Special",
    ["@markup.raw"]                 = "String",
    ["@markup.raw.markdown_inline"] = { bg = c.terminal_black, fg = c.blue },
    ["@markup.strikethrough"]       = { strikethrough = true },
    ["@markup.strong"]              = { bold = true },
    ["@markup.underline"]           = { underline = true },
    ["@module"]                     = "Include",
    ["@module.builtin"]             = { fg = c.red }, -- Variable names that are defined by the languages, like `this` or `self`.
    ["@namespace.builtin"]          = "@variable.builtin",
    ["@none"]                       = { fg = c.fg, nocombine = true }, -- interpolations inside strings: plain code, not string
    ["@number"]                     = "Number",
    ["@number.float"]               = "Float",
    ["@operator"]                   = { fg = c.blue5 }, -- For any operator: `+`, but also `->` and `*` in C.
    ["@property"]                   = { fg = c.green1 },
    ["@punctuation.bracket"]        = { fg = c.fg_dark }, -- For brackets and parens.
    ["@punctuation.delimiter"]      = { fg = c.blue5 }, -- For delimiters ie: `.`
    ["@punctuation.special"]        = { fg = c.blue5 }, -- For special symbols (e.g. `{}` in string interpolation)
    ["@punctuation.special.interpolation"] = { fg = "#868686", bold = true, nocombine = true }, -- `{}` of Python f-string interpolations: plain code look (see queries/python/highlights.scm)
    ["@punctuation.special.markdown"] = { fg = c.orange }, -- For special symbols (e.g. `{}` in string interpolation)
    ["@string"]                     = "String",
    ["@string.documentation"]       = { fg = c.yellow },
    ["@string.escape"]              = { fg = c.magenta }, -- For escape characters within a string.
    ["@string.regexp"]              = { fg = c.blue6 }, -- For regexes.
    ["@tag"]                        = "Label",
    ["@tag.attribute"]              = { fg = c.green1 },
    ["@tag.delimiter"]              = { fg = c.blue1, nocombine = true }, -- `<`/`>` of JSX: own color, no bold of @operator
    ["@tag.delimiter.tsx"]          = { fg = Util.blend_bg(c.blue, 0.7) },
    ["@tag.tsx"]                    = { fg = c.red, nocombine = true }, -- a component must not take the bold of the @tag.builtin below
    ["@tag.javascript"]             = { fg = c.red, nocombine = true },
    ["@type"]                       = "Type",
    ["@type.builtin"]               = { fg = Util.blend_bg(c.blue1, 0.8) },
    ["@type.definition"]            = "Typedef",
    ["@type.qualifier"]             = "@keyword",
    ["@variable"]                   = { fg = c.fg, style = opts.styles.variables }, -- Any variable name that does not have another highlight.
    ["@variable.builtin"]           = { fg = c.red }, -- Variable names that are defined by the languages, like `this` or `self`.
    ["@variable.member"]            = { fg = c.green1 }, -- For fields.
    ["@variable.parameter"]         = { fg = c.yellow }, -- For parameters of a function.
    ["@variable.parameter.builtin"] = { fg = Util.blend_fg(c.yellow, 0.8) }, -- For builtin parameters of a function, e.g. "..." or Smali's p[1-99]
  }

  -- The text of a comment is comment text: captures of the languages nested in comments (the `comment`
  -- parser, luadoc, jsdoc; lists come from their highlights queries) look like `@comment`. The tags
  -- (`@comment.todo` and the like) keep their own colors.
  local nested = {
    comment = { "constant", "number", "punctuation.bracket", "punctuation.delimiter", "string.special.url" },
    luadoc = {
      "comment",
      "constant.builtin",
      "function.macro",
      "keyword",
      "keyword.coroutine",
      "keyword.function",
      "keyword.import",
      "keyword.modifier",
      "keyword.return",
      "module",
      "number",
      "operator",
      "punctuation.bracket",
      "punctuation.delimiter",
      "punctuation.special",
      "string",
      "string.special.path",
      "type",
      "type.builtin",
      "variable",
      "variable.builtin",
      "variable.member",
      "variable.parameter",
    },
    jsdoc = {
      "function",
      "keyword",
      "property",
      "punctuation.bracket",
      "punctuation.delimiter",
      "type",
      "variable",
      "variable.parameter",
    },
  }
  for lang, captures in pairs(nested) do
    for _, capture in ipairs(captures) do
      ret["@" .. capture .. "." .. lang] = "@comment"
    end
  end

  for i, color in ipairs(c.rainbow) do
    -- bold level-2 heading keeps the former (darker) yellow
    local hc = i == 2 and "#a68c11" or i == 1 and "#0077af" or color
    ret["@markup.heading." .. i .. ".markdown"] = { fg = hc, bold = true, bg = Util.blend_bg(hc, 0.1) }
  end
  return ret
end

return M
