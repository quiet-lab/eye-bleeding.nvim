local Util = require("eye-bleeding.util")

local M = {}

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    ["@lsp.type.boolean"]                      = "@boolean",
    ["@lsp.type.class"] = {}, -- the type look comes from treesitter
    ["@lsp.type.struct"] = {}, -- the type look comes from treesitter
    ["@lsp.type.type"] = {}, -- the type look comes from treesitter
    ["@lsp.type.typeParameter"] = {}, -- the type look comes from treesitter
    ["@lsp.type.builtinType"]                  = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.type.comment"]                      = "@comment",
    ["@lsp.type.decorator"]                    = "@attribute",
    ["@lsp.type.deriveHelper"]                 = "@attribute",
    ["@lsp.type.enum"]                         = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.type.enumMember"]                   = "@constant",
    ["@lsp.type.escapeSequence"]               = "@string.escape",
    ["@lsp.type.formatSpecifier"]              = "@markup.list",
    ["@lsp.type.generic"]                      = "@variable",
    ["@lsp.type.interface"]                    = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.type.keyword"]                      = {}, -- the look comes from treesitter: a plain @keyword has its own color
    ["@lsp.type.lifetime"]                     = "@keyword.storage",
    ["@lsp.type.namespace"]                    = "@module",
    ["@lsp.type.namespace.python"]             = "@module",
    ["@lsp.type.number"]                       = "@number",
    ["@lsp.type.operator"]                     = {}, -- the look comes from treesitter: the tokens of rust-analyzer must not recolor `!` of macros, `#` of attributes, format strings
    ["@lsp.type.punctuation"]                  = {}, -- the look comes from treesitter, as for operators
    ["@lsp.type.parameter"]                    = "@variable.parameter",
    ["@lsp.type.property"]                     = "@property",
    ["@lsp.type.selfKeyword"]                  = "@variable.builtin",
    ["@lsp.type.selfTypeKeyword"]              = "@variable.builtin",
    ["@lsp.type.string"]                       = "@string",
    ["@lsp.type.typeAlias"]                    = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.type.unresolvedReference"]          = { undercurl = true, sp = c.error },
    ["@lsp.type.variable"]                     = {}, -- use treesitter styles for regular variables
    ["@lsp.typemod.class.defaultLibrary"]      = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.typemod.enum.defaultLibrary"]       = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.typemod.enumMember.defaultLibrary"] = "@constant.builtin",
    ["@lsp.typemod.function.defaultLibrary"]   = "@function.builtin",
    ["@lsp.typemod.keyword.async"]             = "@keyword.coroutine",
    ["@lsp.typemod.keyword.injected"]          = {}, -- the look comes from treesitter
    ["@lsp.type.macro"]                        = {}, -- the look comes from treesitter (queries/rust/highlights.scm): built-in and own macros differ
    ["@lsp.typemod.macro.defaultLibrary"]      = {},
    ["@lsp.typemod.macro.library"]             = {},
    ["@lsp.typemod.method.defaultLibrary"]     = "@function.builtin",
    ["@lsp.typemod.operator.injected"]         = {}, -- the look comes from treesitter
    ["@lsp.typemod.string.injected"]           = "@string",
    ["@lsp.typemod.struct.defaultLibrary"]     = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.typemod.type.defaultLibrary"]       = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.typemod.typeAlias.defaultLibrary"]  = {}, -- the type look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.typemod.variable.callable"]         = {}, -- the function look comes from treesitter (nocombine must not hide call italics)
    ["@lsp.type.function"]                     = {}, -- declaration and call differ only in treesitter
    ["@lsp.type.method"]                       = {},
    ["@lsp.typemod.function.declaration"]      = {},
    ["@lsp.typemod.function.definition"]       = {},
    ["@lsp.typemod.method.declaration"]        = {},
    ["@lsp.typemod.method.definition"]         = {},
    ["@lsp.typemod.variable.defaultLibrary"]   = "@variable.builtin",
    ["@lsp.typemod.variable.injected"]         = "@variable",
    ["@lsp.typemod.variable.static"]           = "@constant",

  }
end

return M
