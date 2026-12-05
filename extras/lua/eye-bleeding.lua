local colors = {
  _name = "eye_bleeding",
  bg = "#000000",
  bg_dark = "#0c0c0c",
  bg_dark1 = "#060606",
  bg_float = "#0c0c0c",
  bg_highlight = "#1c1c1c",
  bg_popup = "#0c0c0c",
  bg_search = "#007ab3",
  bg_sidebar = "#0c0c0c",
  bg_statusline = "#0c0c0c",
  bg_visual = "#003d5a",
  black = "#000000",
  blue = "#00aeff",
  blue0 = "#007ab3",
  blue1 = "#00d4fd",
  blue2 = "#00bab4",
  blue5 = "#2feaea",
  blue6 = "#79d0d0",
  blue7 = "#003d59",
  border = "#444444",
  border_highlight = "#00aaca",
  comment = "#666666",
  cyan = "#00fafa",
  dark3 = "#555555",
  dark5 = "#7a7a7a",
  diff = {
    add = "#002826",
    change = "#00090d",
    delete = "#400404",
    text = "#003d59"
  },
  error = "#ff0f0f",
  fg = "#bababa",
  fg_dark = "#959595",
  fg_float = "#bababa",
  fg_gutter = "#444444",
  fg_sidebar = "#959595",
  git = {
    add = "#66b280",
    change = "#3d7bbd",
    delete = "#e62727",
    ignore = "#555555"
  },
  green = "#42b44a",
  green1 = "#2fbab6",
  green2 = "#009e99",
  hint = "#00bab4",
  info = "#00bab4",
  magenta = "#cf69ff",
  magenta2 = "#bf4373",
  none = "NONE",
  orange = "#ff8800",
  purple = "#a654cc",
  rainbow = { "#00aeff", "#e3c017", "#42b44a", "#00bab4", "#cf69ff", "#a654cc", "#ff8800", "#ff2b2b" },
  red = "#ff2b2b",
  red1 = "#ff0f0f",
  teal = "#00bab4",
  terminal = {
    black = "#000000",
    black_bright = "#4d4d4d",
    blue = "#00aeff",
    blue_bright = "#5fbaff",
    cyan = "#00fafa",
    cyan_bright = "#a3ffff",
    green = "#42b44a",
    green_bright = "#00e82d",
    magenta = "#cf69ff",
    magenta_bright = "#d481ff",
    red = "#ff2b2b",
    red_bright = "#ff5555",
    white = "#959595",
    white_bright = "#bababa",
    yellow = "#e3c017",
    yellow_bright = "#ffe49e"
  },
  terminal_black = "#4d4d4d",
  todo = "#00aeff",
  warning = "#e3c017",
  yellow = "#e3c017"
}

local highlights = {
  ["@annotation"] = "PreProc",
  ["@attribute"] = {
    fg = "#78b31a"
  },
  ["@attribute.builtin"] = {
    bold = true
  },
  ["@boolean"] = {
    bold = true,
    fg = "#ff8800"
  },
  ["@character"] = "Character",
  ["@character.printf"] = "SpecialChar",
  ["@character.special"] = "SpecialChar",
  ["@comment"] = {
    fg = "#666666",
    italic = true
  },
  ["@comment.documentation"] = {
    fg = "#666666",
    italic = true,
    nocombine = true
  },
  ["@comment.error"] = {
    bold = true,
    fg = "#ff2b2b"
  },
  ["@comment.hint"] = {
    fg = "#00bab4"
  },
  ["@comment.info"] = {
    fg = "#00bab4"
  },
  ["@comment.luadoc"] = "@comment",
  ["@comment.note"] = {
    bold = true,
    fg = "#bababa"
  },
  ["@comment.todo"] = {
    bold = true,
    fg = "#00bab4"
  },
  ["@comment.warning"] = {
    bold = true,
    fg = "#e86c00"
  },
  ["@constant"] = {
    fg = "#ff8800"
  },
  ["@constant.builtin"] = {
    bold = true,
    fg = "#42b44a"
  },
  ["@constant.builtin.luadoc"] = "@comment",
  ["@constant.comment"] = "@comment",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#e3c017",
    italic = true,
    nocombine = true
  },
  ["@constructor.lua"] = {
    fg = "#cf69ff"
  },
  ["@constructor.tsx"] = {
    fg = "#00d4fd"
  },
  ["@diff.delta"] = "DiffChange",
  ["@diff.minus"] = "DiffDelete",
  ["@diff.plus"] = "DiffAdd",
  ["@function"] = {
    fg = "#42b44a",
    nocombine = true
  },
  ["@function.builtin"] = {
    bold = true,
    fg = "#42b44a"
  },
  ["@function.builtin.dunder"] = {
    bold = true,
    fg = "#42b44a",
    nocombine = true
  },
  ["@function.builtin.dunder.call"] = {
    bold = true,
    fg = "#42b44a",
    italic = true,
    nocombine = true
  },
  ["@function.call"] = {
    fg = "#42b44a",
    italic = true,
    nocombine = true
  },
  ["@function.jsdoc"] = "@comment",
  ["@function.macro"] = {
    fg = "#ff0303",
    nocombine = true
  },
  ["@function.macro.builtin"] = {
    bold = true,
    fg = "#ff0303",
    nocombine = true
  },
  ["@function.macro.luadoc"] = "@comment",
  ["@function.method"] = {
    fg = "#42b44a",
    nocombine = true
  },
  ["@function.method.call"] = {
    fg = "#42b44a",
    italic = true,
    nocombine = true
  },
  ["@keyword"] = {
    bold = true
  },
  ["@keyword.conditional"] = {
    bold = true,
    fg = "#00fafa"
  },
  ["@keyword.coroutine"] = {
    bold = true,
    fg = "#a1ba23"
  },
  ["@keyword.coroutine.luadoc"] = "@comment",
  ["@keyword.debug"] = {
    bold = true,
    fg = "#ff8800"
  },
  ["@keyword.directive"] = {
    bold = true,
    fg = "#00fafa"
  },
  ["@keyword.directive.define"] = {
    bold = true,
    fg = "#00fafa"
  },
  ["@keyword.exception"] = {
    bold = true,
    fg = "#ff0f0f"
  },
  ["@keyword.function"] = {
    bold = true,
    fg = "#42b44a"
  },
  ["@keyword.function.luadoc"] = "@comment",
  ["@keyword.import"] = {
    bold = true,
    fg = "#66b280"
  },
  ["@keyword.import.luadoc"] = "@comment",
  ["@keyword.jsdoc"] = "@comment",
  ["@keyword.luadoc"] = "@comment",
  ["@keyword.modifier.luadoc"] = "@comment",
  ["@keyword.operator"] = {
    bold = true,
    fg = "#cf69ff"
  },
  ["@keyword.repeat"] = {
    bold = true,
    fg = "#cf69ff"
  },
  ["@keyword.return"] = {
    bold = true,
    fg = "#db1fa9"
  },
  ["@keyword.return.luadoc"] = "@comment",
  ["@keyword.storage"] = {
    bold = true,
    fg = "#b89c13"
  },
  ["@keyword.type"] = {
    bold = true,
    fg = "#b89c13"
  },
  ["@label"] = {
    fg = "#00aeff"
  },
  ["@lsp.type.boolean"] = "@boolean",
  ["@lsp.type.builtinType"] = {},
  ["@lsp.type.class"] = {},
  ["@lsp.type.comment"] = "@comment",
  ["@lsp.type.decorator"] = "@attribute",
  ["@lsp.type.deriveHelper"] = "@attribute",
  ["@lsp.type.enum"] = {},
  ["@lsp.type.enumMember"] = "@constant",
  ["@lsp.type.escapeSequence"] = "@string.escape",
  ["@lsp.type.formatSpecifier"] = "@markup.list",
  ["@lsp.type.function"] = {},
  ["@lsp.type.generic"] = "@variable",
  ["@lsp.type.interface"] = {},
  ["@lsp.type.keyword"] = "@keyword",
  ["@lsp.type.lifetime"] = "@keyword.storage",
  ["@lsp.type.macro"] = {},
  ["@lsp.type.method"] = {},
  ["@lsp.type.namespace"] = "@module",
  ["@lsp.type.namespace.python"] = "@module",
  ["@lsp.type.number"] = "@number",
  ["@lsp.type.operator"] = "@operator",
  ["@lsp.type.parameter"] = "@variable.parameter",
  ["@lsp.type.property"] = "@property",
  ["@lsp.type.selfKeyword"] = "@variable.builtin",
  ["@lsp.type.selfTypeKeyword"] = "@variable.builtin",
  ["@lsp.type.string"] = "@string",
  ["@lsp.type.struct"] = {},
  ["@lsp.type.type"] = {},
  ["@lsp.type.typeAlias"] = {},
  ["@lsp.type.typeParameter"] = {},
  ["@lsp.type.unresolvedReference"] = {
    sp = "#ff0f0f",
    undercurl = true
  },
  ["@lsp.type.variable"] = {},
  ["@lsp.typemod.class.defaultLibrary"] = {},
  ["@lsp.typemod.enum.defaultLibrary"] = {},
  ["@lsp.typemod.enumMember.defaultLibrary"] = "@constant.builtin",
  ["@lsp.typemod.function.declaration"] = {},
  ["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.function.definition"] = {},
  ["@lsp.typemod.keyword.async"] = "@keyword.coroutine",
  ["@lsp.typemod.keyword.injected"] = "@keyword",
  ["@lsp.typemod.macro.defaultLibrary"] = {},
  ["@lsp.typemod.macro.library"] = {},
  ["@lsp.typemod.method.declaration"] = {},
  ["@lsp.typemod.method.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.method.definition"] = {},
  ["@lsp.typemod.operator.injected"] = "@operator",
  ["@lsp.typemod.string.injected"] = "@string",
  ["@lsp.typemod.struct.defaultLibrary"] = {},
  ["@lsp.typemod.type.defaultLibrary"] = {},
  ["@lsp.typemod.typeAlias.defaultLibrary"] = {},
  ["@lsp.typemod.variable.callable"] = {},
  ["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",
  ["@lsp.typemod.variable.injected"] = "@variable",
  ["@lsp.typemod.variable.static"] = "@constant",
  ["@markup"] = "@none",
  ["@markup.emphasis"] = {
    italic = true
  },
  ["@markup.environment"] = "Macro",
  ["@markup.environment.name"] = "Type",
  ["@markup.heading"] = "Title",
  ["@markup.heading.1.markdown"] = {
    bg = "#00111a",
    bold = true,
    fg = "#00aeff"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#1a1500",
    bold = true,
    fg = "#b89c13"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#081509",
    bold = true,
    fg = "#42b44a"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#001312",
    bold = true,
    fg = "#00bab4"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#150b1a",
    bold = true,
    fg = "#cf69ff"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#110814",
    bold = true,
    fg = "#a654cc"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#1a0e00",
    bold = true,
    fg = "#ff8800"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#1a0404",
    bold = true,
    fg = "#ff2b2b"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#00bab4"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#2feaea"
  },
  ["@markup.list.checked"] = {
    fg = "#2fbab6"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#ff8800"
  },
  ["@markup.list.unchecked"] = {
    fg = "#00aeff"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#4d4d4d",
    fg = "#00aeff"
  },
  ["@markup.strikethrough"] = {
    strikethrough = true
  },
  ["@markup.strong"] = {
    bold = true
  },
  ["@markup.underline"] = {
    underline = true
  },
  ["@module"] = {
    fg = "#bababa",
    nocombine = true
  },
  ["@module.builtin"] = {
    bold = true,
    fg = "#bababa",
    nocombine = true
  },
  ["@module.luadoc"] = "@comment",
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {
    fg = "#bababa",
    nocombine = true
  },
  ["@number"] = "Number",
  ["@number.comment"] = "@comment",
  ["@number.float"] = "Float",
  ["@number.luadoc"] = "@comment",
  ["@operator"] = {
    fg = "#2feaea"
  },
  ["@operator.luadoc"] = "@comment",
  ["@property"] = {
    fg = "#bababa",
    nocombine = true
  },
  ["@property.jsdoc"] = "@comment",
  ["@punctuation"] = {
    bold = true
  },
  ["@punctuation.bracket"] = {
    bold = true
  },
  ["@punctuation.bracket.comment"] = "@comment",
  ["@punctuation.bracket.jsdoc"] = "@comment",
  ["@punctuation.bracket.luadoc"] = "@comment",
  ["@punctuation.delimiter"] = {
    fg = "#2feaea"
  },
  ["@punctuation.delimiter.comment"] = "@comment",
  ["@punctuation.delimiter.jsdoc"] = "@comment",
  ["@punctuation.delimiter.luadoc"] = "@comment",
  ["@punctuation.special"] = {
    fg = "#2feaea"
  },
  ["@punctuation.special.luadoc"] = "@comment",
  ["@punctuation.special.markdown"] = {
    fg = "#ff8800"
  },
  ["@string"] = {
    fg = "#00aeff",
    italic = true
  },
  ["@string.documentation"] = {
    fg = "#699852",
    italic = true
  },
  ["@string.escape"] = {
    fg = "#cf69ff"
  },
  ["@string.luadoc"] = "@comment",
  ["@string.regexp"] = {
    fg = "#ff5999"
  },
  ["@string.special.path.luadoc"] = "@comment",
  ["@string.special.url.comment"] = "@comment",
  ["@tag"] = "Label",
  ["@tag.attribute"] = {
    fg = "#2fbab6"
  },
  ["@tag.builtin"] = {
    bold = true,
    fg = "#00d4fd"
  },
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#007ab3"
  },
  ["@tag.javascript"] = {
    fg = "#ff2b2b",
    nocombine = true
  },
  ["@tag.tsx"] = {
    fg = "#ff2b2b",
    nocombine = true
  },
  ["@type"] = {
    fg = "#e3c017",
    nocombine = true
  },
  ["@type.builtin"] = {
    bold = true,
    fg = "#b89c13",
    nocombine = true
  },
  ["@type.builtin.luadoc"] = "@comment",
  ["@type.definition"] = {
    fg = "#e3c017",
    nocombine = true
  },
  ["@type.jsdoc"] = "@comment",
  ["@type.luadoc"] = "@comment",
  ["@type.qualifier"] = "@keyword",
  ["@variable"] = {},
  ["@variable.builtin"] = {
    bold = true
  },
  ["@variable.builtin.dunder"] = {
    bold = true,
    fg = "#bababa",
    nocombine = true
  },
  ["@variable.builtin.dunder.invalid"] = {
    fg = "#ff2b2b",
    nocombine = true,
    strikethrough = true
  },
  ["@variable.builtin.luadoc"] = "@comment",
  ["@variable.jsdoc"] = "@comment",
  ["@variable.luadoc"] = "@comment",
  ["@variable.member"] = {
    fg = "#bababa",
    nocombine = true
  },
  ["@variable.member.luadoc"] = "@comment",
  ["@variable.parameter"] = {
    fg = "#bababa",
    nocombine = true
  },
  ["@variable.parameter.builtin"] = {
    bold = true,
    fg = "#bababa",
    nocombine = true
  },
  ["@variable.parameter.jsdoc"] = "@comment",
  ["@variable.parameter.luadoc"] = "@comment",
  ALEErrorSign = {
    fg = "#ff0f0f"
  },
  ALEWarningSign = {
    fg = "#e3c017"
  },
  AerialArrayIcon = "LspKindArray",
  AerialBooleanIcon = "LspKindBoolean",
  AerialClassIcon = "LspKindClass",
  AerialColorIcon = "LspKindColor",
  AerialConstantIcon = "LspKindConstant",
  AerialConstructorIcon = "LspKindConstructor",
  AerialEnumIcon = "LspKindEnum",
  AerialEnumMemberIcon = "LspKindEnumMember",
  AerialEventIcon = "LspKindEvent",
  AerialFieldIcon = "LspKindField",
  AerialFileIcon = "LspKindFile",
  AerialFolderIcon = "LspKindFolder",
  AerialFunctionIcon = "LspKindFunction",
  AerialGuide = {
    fg = "#444444"
  },
  AerialInterfaceIcon = "LspKindInterface",
  AerialKeyIcon = "LspKindKey",
  AerialKeywordIcon = "LspKindKeyword",
  AerialLine = "LspInlayHint",
  AerialMethodIcon = "LspKindMethod",
  AerialModuleIcon = "LspKindModule",
  AerialNamespaceIcon = "LspKindNamespace",
  AerialNormal = {
    bg = "NONE",
    fg = "#bababa"
  },
  AerialNullIcon = "LspKindNull",
  AerialNumberIcon = "LspKindNumber",
  AerialObjectIcon = "LspKindObject",
  AerialOperatorIcon = "LspKindOperator",
  AerialPackageIcon = "LspKindPackage",
  AerialPropertyIcon = "LspKindProperty",
  AerialReferenceIcon = "LspKindReference",
  AerialSnippetIcon = "LspKindSnippet",
  AerialStringIcon = "LspKindString",
  AerialStructIcon = "LspKindStruct",
  AerialTextIcon = "LspKindText",
  AerialTypeParameterIcon = "LspKindTypeParameter",
  AerialUnitIcon = "LspKindUnit",
  AerialValueIcon = "LspKindValue",
  AerialVariableIcon = "LspKindVariable",
  AlphaButtons = {
    fg = "#00fafa"
  },
  AlphaFooter = {
    fg = "#00d4fd"
  },
  AlphaHeader = {
    fg = "#00aeff"
  },
  AlphaHeaderLabel = {
    fg = "#ff8800"
  },
  AlphaShortcut = {
    fg = "#ff8800"
  },
  BlinkCmpDoc = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  BlinkCmpDocBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  BlinkCmpGhostText = {
    fg = "#4d4d4d"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#00bab4"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#00bab4"
  },
  BlinkCmpKindDefault = {
    bg = "NONE",
    fg = "#959595"
  },
  BlinkCmpKindEnum = "LspKindEnum",
  BlinkCmpKindEnumMember = "LspKindEnumMember",
  BlinkCmpKindEvent = "LspKindEvent",
  BlinkCmpKindField = "LspKindField",
  BlinkCmpKindFile = "LspKindFile",
  BlinkCmpKindFolder = "LspKindFolder",
  BlinkCmpKindFunction = "LspKindFunction",
  BlinkCmpKindInterface = "LspKindInterface",
  BlinkCmpKindKey = "LspKindKey",
  BlinkCmpKindKeyword = "LspKindKeyword",
  BlinkCmpKindMethod = "LspKindMethod",
  BlinkCmpKindModule = "LspKindModule",
  BlinkCmpKindNamespace = "LspKindNamespace",
  BlinkCmpKindNull = "LspKindNull",
  BlinkCmpKindNumber = "LspKindNumber",
  BlinkCmpKindObject = "LspKindObject",
  BlinkCmpKindOperator = "LspKindOperator",
  BlinkCmpKindPackage = "LspKindPackage",
  BlinkCmpKindProperty = "LspKindProperty",
  BlinkCmpKindReference = "LspKindReference",
  BlinkCmpKindSnippet = "LspKindSnippet",
  BlinkCmpKindString = "LspKindString",
  BlinkCmpKindStruct = "LspKindStruct",
  BlinkCmpKindSupermaven = {
    bg = "NONE",
    fg = "#00bab4"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#00bab4"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#bababa"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#444444",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#00d4fd"
  },
  BlinkCmpMenu = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  BlinkCmpMenuBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  BlinkCmpSignatureHelp = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  Bold = {
    bold = true,
    fg = "#bababa"
  },
  BufferAlternate = {
    bg = "#444444",
    fg = "#bababa"
  },
  BufferAlternateADDED = {
    bg = "#444444",
    fg = "#66b280"
  },
  BufferAlternateCHANGED = {
    bg = "#444444",
    fg = "#3d7bbd"
  },
  BufferAlternateDELETED = {
    bg = "#444444",
    fg = "#e62727"
  },
  BufferAlternateERROR = {
    bg = "#444444",
    fg = "#ff0f0f"
  },
  BufferAlternateHINT = {
    bg = "#444444",
    fg = "#00bab4"
  },
  BufferAlternateINFO = {
    bg = "#444444",
    fg = "#00bab4"
  },
  BufferAlternateIndex = {
    bg = "#444444",
    fg = "#00bab4"
  },
  BufferAlternateMod = {
    bg = "#444444",
    fg = "#e3c017"
  },
  BufferAlternateSign = {
    bg = "#444444",
    fg = "#00bab4"
  },
  BufferAlternateTarget = {
    bg = "#444444",
    fg = "#ff2b2b"
  },
  BufferAlternateWARN = {
    bg = "#444444",
    fg = "#e3c017"
  },
  BufferCurrent = {
    bg = "#000000",
    fg = "#bababa"
  },
  BufferCurrentADDED = {
    bg = "#000000",
    fg = "#66b280"
  },
  BufferCurrentCHANGED = {
    bg = "#000000",
    fg = "#3d7bbd"
  },
  BufferCurrentDELETED = {
    bg = "#000000",
    fg = "#e62727"
  },
  BufferCurrentERROR = {
    bg = "#000000",
    fg = "#ff0f0f"
  },
  BufferCurrentHINT = {
    bg = "#000000",
    fg = "#00bab4"
  },
  BufferCurrentINFO = {
    bg = "#000000",
    fg = "#00bab4"
  },
  BufferCurrentIndex = {
    bg = "#000000",
    fg = "#00bab4"
  },
  BufferCurrentMod = {
    bg = "#000000",
    fg = "#e3c017"
  },
  BufferCurrentSign = {
    bg = "#000000",
    fg = "#000000"
  },
  BufferCurrentTarget = {
    bg = "#000000",
    fg = "#ff2b2b"
  },
  BufferCurrentWARN = {
    bg = "#000000",
    fg = "#e3c017"
  },
  BufferInactive = {
    bg = "#0b0b0b",
    fg = "#626262"
  },
  BufferInactiveADDED = {
    bg = "#0b0b0b",
    fg = "#528e66"
  },
  BufferInactiveCHANGED = {
    bg = "#0b0b0b",
    fg = "#316297"
  },
  BufferInactiveDELETED = {
    bg = "#0b0b0b",
    fg = "#b81f1f"
  },
  BufferInactiveERROR = {
    bg = "#0b0b0b",
    fg = "#cc0c0c"
  },
  BufferInactiveHINT = {
    bg = "#0b0b0b",
    fg = "#009590"
  },
  BufferInactiveINFO = {
    bg = "#0b0b0b",
    fg = "#009590"
  },
  BufferInactiveIndex = {
    bg = "#0b0b0b",
    fg = "#7a7a7a"
  },
  BufferInactiveMod = {
    bg = "#0b0b0b",
    fg = "#ccaa00"
  },
  BufferInactiveSign = {
    bg = "#0b0b0b",
    fg = "#000000"
  },
  BufferInactiveTarget = {
    bg = "#0b0b0b",
    fg = "#ff2b2b"
  },
  BufferInactiveWARN = {
    bg = "#0b0b0b",
    fg = "#ccaa00"
  },
  BufferLineIndicatorSelected = {
    fg = "#3d7bbd"
  },
  BufferOffset = {
    bg = "#0c0c0c",
    fg = "#7a7a7a"
  },
  BufferTabpageFill = {
    bg = "#161616",
    fg = "#7a7a7a"
  },
  BufferTabpages = {
    bg = "#0c0c0c",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  BufferVisibleADDED = {
    bg = "#0c0c0c",
    fg = "#66b280"
  },
  BufferVisibleCHANGED = {
    bg = "#0c0c0c",
    fg = "#3d7bbd"
  },
  BufferVisibleDELETED = {
    bg = "#0c0c0c",
    fg = "#e62727"
  },
  BufferVisibleERROR = {
    bg = "#0c0c0c",
    fg = "#ff0f0f"
  },
  BufferVisibleHINT = {
    bg = "#0c0c0c",
    fg = "#00bab4"
  },
  BufferVisibleINFO = {
    bg = "#0c0c0c",
    fg = "#00bab4"
  },
  BufferVisibleIndex = {
    bg = "#0c0c0c",
    fg = "#00bab4"
  },
  BufferVisibleMod = {
    bg = "#0c0c0c",
    fg = "#e3c017"
  },
  BufferVisibleSign = {
    bg = "#0c0c0c",
    fg = "#00bab4"
  },
  BufferVisibleTarget = {
    bg = "#0c0c0c",
    fg = "#ff2b2b"
  },
  BufferVisibleWARN = {
    bg = "#0c0c0c",
    fg = "#e3c017"
  },
  Character = {
    fg = "#42b44a"
  },
  CmpDocumentation = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  CmpDocumentationBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  CmpGhostText = {
    fg = "#4d4d4d"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#bababa"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#444444",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#00d4fd"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#00d4fd"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindCodeium = {
    bg = "NONE",
    fg = "#00bab4"
  },
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindCopilot = {
    bg = "NONE",
    fg = "#00bab4"
  },
  CmpItemKindDefault = {
    bg = "NONE",
    fg = "#959595"
  },
  CmpItemKindEnum = "LspKindEnum",
  CmpItemKindEnumMember = "LspKindEnumMember",
  CmpItemKindEvent = "LspKindEvent",
  CmpItemKindField = "LspKindField",
  CmpItemKindFile = "LspKindFile",
  CmpItemKindFolder = "LspKindFolder",
  CmpItemKindFunction = "LspKindFunction",
  CmpItemKindInterface = "LspKindInterface",
  CmpItemKindKey = "LspKindKey",
  CmpItemKindKeyword = "LspKindKeyword",
  CmpItemKindMethod = "LspKindMethod",
  CmpItemKindModule = "LspKindModule",
  CmpItemKindNamespace = "LspKindNamespace",
  CmpItemKindNull = "LspKindNull",
  CmpItemKindNumber = "LspKindNumber",
  CmpItemKindObject = "LspKindObject",
  CmpItemKindOperator = "LspKindOperator",
  CmpItemKindPackage = "LspKindPackage",
  CmpItemKindProperty = "LspKindProperty",
  CmpItemKindReference = "LspKindReference",
  CmpItemKindSnippet = "LspKindSnippet",
  CmpItemKindString = "LspKindString",
  CmpItemKindStruct = "LspKindStruct",
  CmpItemKindSupermaven = {
    bg = "NONE",
    fg = "#00bab4"
  },
  CmpItemKindTabNine = {
    bg = "NONE",
    fg = "#00bab4"
  },
  CmpItemKindText = "LspKindText",
  CmpItemKindTypeParameter = "LspKindTypeParameter",
  CmpItemKindUnit = "LspKindUnit",
  CmpItemKindValue = "LspKindValue",
  CmpItemKindVariable = "LspKindVariable",
  CmpItemMenu = {
    bg = "NONE",
    fg = "#666666"
  },
  CodeBlock = {
    bg = "#0c0c0c"
  },
  CodeiumSuggestion = {
    fg = "#4d4d4d"
  },
  ColorColumn = {
    bg = "#1c1c1c"
  },
  Comment = {
    fg = "#666666",
    italic = true
  },
  ComplHint = {
    fg = "#4d4d4d"
  },
  Conceal = {
    fg = "#7a7a7a"
  },
  Constant = {
    fg = "#ff8800"
  },
  CopilotAnnotation = {
    fg = "#4d4d4d"
  },
  CopilotSuggestion = {
    fg = "#4d4d4d"
  },
  CurSearch = "IncSearch",
  Cursor = {
    bg = "#bababa",
    fg = "#000000"
  },
  CursorColumn = {
    bg = "#1c1c1c"
  },
  CursorIM = {
    bg = "#bababa",
    fg = "#000000"
  },
  CursorLine = {
    bg = "#1c1c1c"
  },
  CursorLineNr = {
    bold = true,
    fg = "#ff8800"
  },
  DapStoppedLine = {
    bg = "#1a1500"
  },
  DashboardDesc = {
    fg = "#00fafa"
  },
  DashboardFiles = {
    fg = "#00aeff"
  },
  DashboardFooter = {
    fg = "#00d4fd"
  },
  DashboardHeader = {
    fg = "#00aeff"
  },
  DashboardIcon = {
    fg = "#00fafa"
  },
  DashboardKey = {
    fg = "#ff8800"
  },
  DashboardMruIcon = {
    fg = "#a654cc"
  },
  DashboardMruTitle = {
    fg = "#00fafa"
  },
  DashboardProjectIcon = {
    fg = "#e3c017"
  },
  DashboardProjectTitle = {
    fg = "#00fafa"
  },
  DashboardProjectTitleIcon = {
    fg = "#ff8800"
  },
  DashboardShortCut = {
    fg = "#00fafa"
  },
  DashboardShortCutIcon = {
    fg = "#cf69ff"
  },
  Debug = {
    fg = "#ff8800"
  },
  DefinitionCount = {
    fg = "#a654cc"
  },
  DefinitionIcon = {
    fg = "#00aeff"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#ff0f0f"
  },
  DiagnosticHint = {
    fg = "#00bab4"
  },
  DiagnosticInfo = {
    fg = "#00bab4"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#ff0f0f",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#00bab4",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#00bab4",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#e3c017",
    undercurl = true
  },
  DiagnosticUnnecessary = {
    fg = "#4d4d4d"
  },
  DiagnosticVirtualTextError = {
    bg = "#1a0202",
    fg = "#ff0f0f"
  },
  DiagnosticVirtualTextHint = {
    bg = "#001312",
    fg = "#00bab4"
  },
  DiagnosticVirtualTextInfo = {
    bg = "#001312",
    fg = "#00bab4"
  },
  DiagnosticVirtualTextWarn = {
    bg = "#1a1500",
    fg = "#e3c017"
  },
  DiagnosticWarn = {
    fg = "#e3c017"
  },
  DiagnosticWarning = "DiagnosticWarn",
  DiffAdd = {
    bg = "#002826"
  },
  DiffChange = {
    bg = "#00090d"
  },
  DiffDelete = {
    bg = "#400404"
  },
  DiffText = {
    bg = "#003d59"
  },
  Directory = {
    fg = "#00aeff"
  },
  EndOfBuffer = {
    fg = "#000000"
  },
  Error = {
    fg = "#ff0f0f"
  },
  ErrorMsg = {
    fg = "#ff0f0f"
  },
  FlashBackdrop = {
    fg = "#555555"
  },
  FlashLabel = {
    bg = "#bf4373",
    bold = true,
    fg = "#bababa"
  },
  Float = "Number",
  FloatBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  FloatTitle = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  FoldColumn = {
    bg = "#000000",
    fg = "#666666"
  },
  Folded = {
    bg = "#444444",
    fg = "#00aeff"
  },
  Foo = {
    bg = "#bf4373",
    fg = "#bababa"
  },
  Function = {
    fg = "#00aeff"
  },
  FzfLuaBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  FzfLuaCursor = "IncSearch",
  FzfLuaDirPart = {
    fg = "#959595"
  },
  FzfLuaFilePart = "FzfLuaFzfNormal",
  FzfLuaFzfCursorLine = "Visual",
  FzfLuaFzfNormal = {
    fg = "#bababa"
  },
  FzfLuaFzfPointer = {
    fg = "#bf4373"
  },
  FzfLuaFzfSeparator = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  FzfLuaTitle = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  GitGutterAdd = {
    fg = "#66b280"
  },
  GitGutterAddLineNr = {
    fg = "#66b280"
  },
  GitGutterChange = {
    fg = "#3d7bbd"
  },
  GitGutterChangeLineNr = {
    fg = "#3d7bbd"
  },
  GitGutterDelete = {
    fg = "#e62727"
  },
  GitGutterDeleteLineNr = {
    fg = "#e62727"
  },
  GitSignsAdd = {
    fg = "#66b280"
  },
  GitSignsChange = {
    fg = "#3d7bbd"
  },
  GitSignsDelete = {
    fg = "#e62727"
  },
  GlyphPalette1 = {
    fg = "#ff0f0f"
  },
  GlyphPalette2 = {
    fg = "#42b44a"
  },
  GlyphPalette3 = {
    fg = "#e3c017"
  },
  GlyphPalette4 = {
    fg = "#00aeff"
  },
  GlyphPalette6 = {
    fg = "#2fbab6"
  },
  GlyphPalette7 = {
    fg = "#bababa"
  },
  GlyphPalette9 = {
    fg = "#ff2b2b"
  },
  GrugFarHelpHeader = {
    fg = "#666666"
  },
  GrugFarHelpHeaderKey = {
    fg = "#00fafa"
  },
  GrugFarInputLabel = {
    fg = "#00d4fd"
  },
  GrugFarInputPlaceholder = {
    fg = "#555555"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#3d7bbd"
  },
  GrugFarResultsHeader = {
    fg = "#ff8800"
  },
  GrugFarResultsLineColumn = {
    fg = "#555555"
  },
  GrugFarResultsLineNo = {
    fg = "#555555"
  },
  GrugFarResultsMatch = {
    bg = "#ff2b2b",
    fg = "#000000"
  },
  GrugFarResultsStats = {
    fg = "#00aeff"
  },
  Headline = "Headline1",
  Headline1 = {
    bg = "#00090d"
  },
  Headline2 = {
    bg = "#0d0b00"
  },
  Headline3 = {
    bg = "#040b04"
  },
  Headline4 = {
    bg = "#000909"
  },
  Headline5 = {
    bg = "#0a050d"
  },
  Headline6 = {
    bg = "#08040a"
  },
  Headline7 = {
    bg = "#0d0700"
  },
  Headline8 = {
    bg = "#0d0202"
  },
  HopNextKey = {
    bold = true,
    fg = "#bf4373"
  },
  HopNextKey1 = {
    bold = true,
    fg = "#00bab4"
  },
  HopNextKey2 = {
    fg = "#00706c"
  },
  HopUnmatched = {
    fg = "#555555"
  },
  IblIndent = {
    fg = "#444444",
    nocombine = true
  },
  IblScope = {
    fg = "#00d4fd",
    nocombine = true
  },
  Identifier = {
    fg = "#cf69ff"
  },
  IlluminatedWordRead = {
    bg = "#444444"
  },
  IlluminatedWordText = {
    bg = "#444444"
  },
  IlluminatedWordWrite = {
    bg = "#444444"
  },
  IncSearch = {
    bg = "#ff8800",
    fg = "#000000"
  },
  IndentBlanklineChar = {
    fg = "#444444",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#00d4fd",
    nocombine = true
  },
  IndentLine = {
    fg = "#444444",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#00d4fd",
    nocombine = true
  },
  Italic = {
    fg = "#bababa",
    italic = true
  },
  Keyword = {
    fg = "#00fafa"
  },
  LazyProgressDone = {
    bold = true,
    fg = "#bf4373"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#444444"
  },
  LeapBackdrop = {
    fg = "#555555"
  },
  LeapLabel = {
    bold = true,
    fg = "#bf4373"
  },
  LeapMatch = {
    bg = "#bf4373",
    bold = true,
    fg = "#bababa"
  },
  LineNr = {
    fg = "#444444"
  },
  LineNrAbove = {
    fg = "#444444"
  },
  LineNrBelow = {
    fg = "#444444"
  },
  LspCodeLens = {
    fg = "#666666"
  },
  LspFloatWinBorder = {
    fg = "#00aaca"
  },
  LspFloatWinNormal = {
    bg = "#0c0c0c"
  },
  LspInfoBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  LspInlayHint = {
    bg = "#000609",
    fg = "#555555"
  },
  LspKindArray = "@punctuation.bracket",
  LspKindBoolean = "@boolean",
  LspKindClass = "@type",
  LspKindColor = "Special",
  LspKindConstant = "@constant",
  LspKindConstructor = "@constructor",
  LspKindEnum = "@lsp.type.enum",
  LspKindEnumMember = "@lsp.type.enumMember",
  LspKindEvent = "Special",
  LspKindField = "@variable.member",
  LspKindFile = "Normal",
  LspKindFolder = "Directory",
  LspKindFunction = "@function",
  LspKindInterface = "@lsp.type.interface",
  LspKindKey = "@variable.member",
  LspKindKeyword = "@lsp.type.keyword",
  LspKindMethod = "@function.method",
  LspKindModule = "@module",
  LspKindNamespace = "@module",
  LspKindNull = "@constant.builtin",
  LspKindNumber = "@number",
  LspKindObject = "@constant",
  LspKindOperator = "@operator",
  LspKindPackage = "@module",
  LspKindProperty = "@property",
  LspKindReference = "@markup.link",
  LspKindSnippet = "Conceal",
  LspKindString = "@string",
  LspKindStruct = "@lsp.type.struct",
  LspKindText = "@markup",
  LspKindTypeParameter = "@lsp.type.typeParameter",
  LspKindUnit = "@lsp.type.struct",
  LspKindValue = "@string",
  LspKindVariable = "@variable",
  LspReferenceRead = {
    bg = "#444444"
  },
  LspReferenceText = {
    bg = "#444444"
  },
  LspReferenceWrite = {
    bg = "#444444"
  },
  LspSagaBorderTitle = {
    fg = "#00fafa"
  },
  LspSagaCodeActionBorder = {
    fg = "#00aeff"
  },
  LspSagaCodeActionContent = {
    fg = "#a654cc"
  },
  LspSagaCodeActionTitle = {
    fg = "#00d4fd"
  },
  LspSagaDefPreviewBorder = {
    fg = "#42b44a"
  },
  LspSagaFinderSelection = {
    fg = "#003d5a"
  },
  LspSagaHoverBorder = {
    fg = "#00aeff"
  },
  LspSagaRenameBorder = {
    fg = "#42b44a"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#ff2b2b"
  },
  LspSignatureActiveParameter = {
    bg = "#001824",
    bold = true
  },
  MatchParen = {
    bold = true,
    fg = "#ff8800"
  },
  MiniAnimateCursor = {
    nocombine = true,
    reverse = true
  },
  MiniAnimateNormalFloat = "NormalFloat",
  MiniClueBorder = "FloatBorder",
  MiniClueDescGroup = "DiagnosticFloatingWarn",
  MiniClueDescSingle = "NormalFloat",
  MiniClueNextKey = "DiagnosticFloatingHint",
  MiniClueNextKeyWithPostkeys = "DiagnosticFloatingError",
  MiniClueSeparator = "DiagnosticFloatingInfo",
  MiniClueTitle = "FloatTitle",
  MiniCompletionActiveParameter = {
    underline = true
  },
  MiniCursorword = {
    bg = "#444444"
  },
  MiniCursorwordCurrent = {
    bg = "#444444"
  },
  MiniDepsChangeAdded = "diffAdded",
  MiniDepsChangeRemoved = "diffRemoved",
  MiniDepsHint = "DiagnosticHint",
  MiniDepsInfo = "DiagnosticInfo",
  MiniDepsMsgBreaking = "DiagnosticWarn",
  MiniDepsPlaceholder = "Comment",
  MiniDepsTitle = "Title",
  MiniDepsTitleError = {
    bg = "#e62727",
    fg = "#000000"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#66b280",
    fg = "#000000"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#66b280"
  },
  MiniDiffSignChange = {
    fg = "#3d7bbd"
  },
  MiniDiffSignDelete = {
    fg = "#e62727"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#bababa"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#0c0c0c",
    bold = true,
    fg = "#00aaca"
  },
  MiniHipatternsFixme = {
    bg = "#ff0f0f",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsHack = {
    bg = "#b89c13",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsNote = {
    bg = "#00bab4",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsTodo = {
    bg = "#00bab4",
    bold = true,
    fg = "#000000"
  },
  MiniIconsAzure = {
    fg = "#00bab4"
  },
  MiniIconsBlue = {
    fg = "#00aeff"
  },
  MiniIconsCyan = {
    fg = "#00bab4"
  },
  MiniIconsGreen = {
    fg = "#42b44a"
  },
  MiniIconsGrey = {
    fg = "#bababa"
  },
  MiniIconsOrange = {
    fg = "#ff8800"
  },
  MiniIconsPurple = {
    fg = "#a654cc"
  },
  MiniIconsRed = {
    fg = "#ff2b2b"
  },
  MiniIconsYellow = {
    fg = "#e3c017"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#00d4fd",
    nocombine = true
  },
  MiniJump = {
    bg = "#bf4373",
    fg = "#ffffff"
  },
  MiniJump2dDim = "Comment",
  MiniJump2dSpot = {
    bold = true,
    fg = "#bf4373",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#0c0c0c",
    fg = "#00bab4",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#ff8800",
    nocombine = true
  },
  MiniMapNormal = "NormalFloat",
  MiniMapSymbolCount = "Special",
  MiniMapSymbolLine = "Title",
  MiniMapSymbolView = "Delimiter",
  MiniNotifyBorder = "FloatBorder",
  MiniNotifyNormal = "NormalFloat",
  MiniNotifyTitle = "FloatTitle",
  MiniOperatorsExchangeFrom = "IncSearch",
  MiniPickBorder = "FloatBorder",
  MiniPickBorderBusy = "DiagnosticFloatingWarn",
  MiniPickBorderText = {
    bg = "#0c0c0c",
    fg = "#00bab4"
  },
  MiniPickHeader = "DiagnosticFloatingHint",
  MiniPickIconDirectory = "Directory",
  MiniPickIconFile = "MiniPickNormal",
  MiniPickMatchCurrent = "CursorLine",
  MiniPickMatchMarked = "Visual",
  MiniPickMatchRanges = "DiagnosticFloatingHint",
  MiniPickNormal = "NormalFloat",
  MiniPickPreviewLine = "CursorLine",
  MiniPickPreviewRegion = "IncSearch",
  MiniPickPrompt = {
    bg = "#0c0c0c",
    fg = "#00bab4"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#e3c017",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#00aeff"
  },
  MiniStarterInactive = {
    fg = "#666666",
    italic = true
  },
  MiniStarterItem = {
    bg = "#000000",
    fg = "#bababa"
  },
  MiniStarterItemBullet = {
    fg = "#00aaca"
  },
  MiniStarterItemPrefix = {
    fg = "#e3c017"
  },
  MiniStarterQuery = {
    fg = "#00bab4"
  },
  MiniStarterSection = {
    fg = "#00d4fd"
  },
  MiniStatuslineDevinfo = {
    bg = "#444444",
    fg = "#959595"
  },
  MiniStatuslineFileinfo = {
    bg = "#444444",
    fg = "#959595"
  },
  MiniStatuslineFilename = {
    bg = "#1c1c1c",
    fg = "#959595"
  },
  MiniStatuslineInactive = {
    bg = "#0c0c0c",
    fg = "#00aeff"
  },
  MiniStatuslineModeCommand = {
    bg = "#b89c13",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeInsert = {
    bg = "#42b44a",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeNormal = {
    bg = "#00aeff",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeOther = {
    bg = "#00bab4",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeReplace = {
    bg = "#ff2b2b",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeVisual = {
    bg = "#cf69ff",
    bold = true,
    fg = "#000000"
  },
  MiniSurround = {
    bg = "#ff8800",
    fg = "#000000"
  },
  MiniTablineCurrent = {
    bg = "#444444",
    fg = "#bababa"
  },
  MiniTablineFill = {
    bg = "#000000"
  },
  MiniTablineHidden = {
    bg = "#0c0c0c",
    fg = "#7a7a7a"
  },
  MiniTablineModifiedCurrent = {
    bg = "#444444",
    fg = "#e3c017"
  },
  MiniTablineModifiedHidden = {
    bg = "#0c0c0c",
    fg = "#b39500"
  },
  MiniTablineModifiedVisible = {
    bg = "#0c0c0c",
    fg = "#e3c017"
  },
  MiniTablineTabpagesection = {
    bg = "#444444",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#ff2b2b"
  },
  MiniTestPass = {
    bold = true,
    fg = "#42b44a"
  },
  MiniTrailspace = {
    bg = "#ff2b2b"
  },
  ModeMsg = {
    bold = true,
    fg = "#959595"
  },
  MoreMsg = {
    fg = "#00aeff"
  },
  MsgArea = {
    fg = "#959595"
  },
  NavicIconsArray = "LspKindArray",
  NavicIconsBoolean = "LspKindBoolean",
  NavicIconsClass = "LspKindClass",
  NavicIconsColor = "LspKindColor",
  NavicIconsConstant = "LspKindConstant",
  NavicIconsConstructor = "LspKindConstructor",
  NavicIconsEnum = "LspKindEnum",
  NavicIconsEnumMember = "LspKindEnumMember",
  NavicIconsEvent = "LspKindEvent",
  NavicIconsField = "LspKindField",
  NavicIconsFile = "LspKindFile",
  NavicIconsFolder = "LspKindFolder",
  NavicIconsFunction = "LspKindFunction",
  NavicIconsInterface = "LspKindInterface",
  NavicIconsKey = "LspKindKey",
  NavicIconsKeyword = "LspKindKeyword",
  NavicIconsMethod = "LspKindMethod",
  NavicIconsModule = "LspKindModule",
  NavicIconsNamespace = "LspKindNamespace",
  NavicIconsNull = "LspKindNull",
  NavicIconsNumber = "LspKindNumber",
  NavicIconsObject = "LspKindObject",
  NavicIconsOperator = "LspKindOperator",
  NavicIconsPackage = "LspKindPackage",
  NavicIconsProperty = "LspKindProperty",
  NavicIconsReference = "LspKindReference",
  NavicIconsSnippet = "LspKindSnippet",
  NavicIconsString = "LspKindString",
  NavicIconsStruct = "LspKindStruct",
  NavicIconsText = "LspKindText",
  NavicIconsTypeParameter = "LspKindTypeParameter",
  NavicIconsUnit = "LspKindUnit",
  NavicIconsValue = "LspKindValue",
  NavicIconsVariable = "LspKindVariable",
  NavicSeparator = {
    bg = "NONE",
    fg = "#bababa"
  },
  NavicText = {
    bg = "NONE",
    fg = "#bababa"
  },
  NeoTreeDimText = {
    fg = "#444444"
  },
  NeoTreeFileName = {
    fg = "#959595"
  },
  NeoTreeGitModified = {
    fg = "#ff8800"
  },
  NeoTreeGitStaged = {
    fg = "#2fbab6"
  },
  NeoTreeGitUntracked = {
    fg = "#cf69ff"
  },
  NeoTreeNormal = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  NeoTreeNormalNC = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  NeoTreeTabActive = {
    bg = "#0c0c0c",
    bold = true,
    fg = "#00aeff"
  },
  NeoTreeTabInactive = {
    bg = "#0a0a0a",
    fg = "#555555"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#0c0c0c",
    fg = "#00aeff"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#0a0a0a",
    fg = "#000000"
  },
  NeogitBranch = {
    fg = "#cf69ff"
  },
  NeogitDiffAddHighlight = {
    bg = "#002826",
    fg = "#66b280"
  },
  NeogitDiffContextHighlight = {
    bg = "#222222",
    fg = "#959595"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#400404",
    fg = "#e62727"
  },
  NeogitHunkHeader = {
    bg = "#1c1c1c",
    fg = "#bababa"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#444444",
    fg = "#00aeff"
  },
  NeogitRemote = {
    fg = "#a654cc"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#a654cc"
  },
  NeotestBorder = {
    fg = "#00aeff"
  },
  NeotestDir = {
    fg = "#00aeff"
  },
  NeotestExpandMarker = {
    fg = "#959595"
  },
  NeotestFailed = {
    fg = "#ff2b2b"
  },
  NeotestFile = {
    fg = "#00bab4"
  },
  NeotestFocused = {
    fg = "#e3c017"
  },
  NeotestIndent = {
    fg = "#959595"
  },
  NeotestMarked = {
    fg = "#00aeff"
  },
  NeotestNamespace = {
    fg = "#009e99"
  },
  NeotestPassed = {
    fg = "#42b44a"
  },
  NeotestRunning = {
    fg = "#e3c017"
  },
  NeotestSkipped = {
    fg = "#00aeff"
  },
  NeotestTarget = {
    fg = "#00aeff"
  },
  NeotestTest = {
    fg = "#959595"
  },
  NeotestWinSelect = {
    fg = "#00aeff"
  },
  NoiceCmdlineIconInput = {
    fg = "#e3c017"
  },
  NoiceCmdlineIconLua = {
    fg = "#00d4fd"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#e3c017"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#00d4fd"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#e3c017"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#00d4fd"
  },
  NoiceCompletionItemKindArray = "LspKindArray",
  NoiceCompletionItemKindBoolean = "LspKindBoolean",
  NoiceCompletionItemKindClass = "LspKindClass",
  NoiceCompletionItemKindColor = "LspKindColor",
  NoiceCompletionItemKindConstant = "LspKindConstant",
  NoiceCompletionItemKindConstructor = "LspKindConstructor",
  NoiceCompletionItemKindDefault = {
    bg = "NONE",
    fg = "#959595"
  },
  NoiceCompletionItemKindEnum = "LspKindEnum",
  NoiceCompletionItemKindEnumMember = "LspKindEnumMember",
  NoiceCompletionItemKindEvent = "LspKindEvent",
  NoiceCompletionItemKindField = "LspKindField",
  NoiceCompletionItemKindFile = "LspKindFile",
  NoiceCompletionItemKindFolder = "LspKindFolder",
  NoiceCompletionItemKindFunction = "LspKindFunction",
  NoiceCompletionItemKindInterface = "LspKindInterface",
  NoiceCompletionItemKindKey = "LspKindKey",
  NoiceCompletionItemKindKeyword = "LspKindKeyword",
  NoiceCompletionItemKindMethod = "LspKindMethod",
  NoiceCompletionItemKindModule = "LspKindModule",
  NoiceCompletionItemKindNamespace = "LspKindNamespace",
  NoiceCompletionItemKindNull = "LspKindNull",
  NoiceCompletionItemKindNumber = "LspKindNumber",
  NoiceCompletionItemKindObject = "LspKindObject",
  NoiceCompletionItemKindOperator = "LspKindOperator",
  NoiceCompletionItemKindPackage = "LspKindPackage",
  NoiceCompletionItemKindProperty = "LspKindProperty",
  NoiceCompletionItemKindReference = "LspKindReference",
  NoiceCompletionItemKindSnippet = "LspKindSnippet",
  NoiceCompletionItemKindString = "LspKindString",
  NoiceCompletionItemKindStruct = "LspKindStruct",
  NoiceCompletionItemKindText = "LspKindText",
  NoiceCompletionItemKindTypeParameter = "LspKindTypeParameter",
  NoiceCompletionItemKindUnit = "LspKindUnit",
  NoiceCompletionItemKindValue = "LspKindValue",
  NoiceCompletionItemKindVariable = "LspKindVariable",
  NonText = {
    fg = "#555555"
  },
  Normal = {
    bg = "#000000",
    fg = "#bababa"
  },
  NormalFloat = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  NormalNC = {
    bg = "#000000",
    fg = "#bababa"
  },
  NormalSB = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  NotifyBackground = {
    bg = "#000000",
    fg = "#bababa"
  },
  NotifyDEBUGBody = {
    bg = "#000000",
    fg = "#bababa"
  },
  NotifyDEBUGBorder = {
    bg = "#000000",
    fg = "#1f1f1f"
  },
  NotifyDEBUGIcon = {
    fg = "#666666"
  },
  NotifyDEBUGTitle = {
    fg = "#666666"
  },
  NotifyERRORBody = {
    bg = "#000000",
    fg = "#bababa"
  },
  NotifyERRORBorder = {
    bg = "#000000",
    fg = "#4d0505"
  },
  NotifyERRORIcon = {
    fg = "#ff0f0f"
  },
  NotifyERRORTitle = {
    fg = "#ff0f0f"
  },
  NotifyINFOBody = {
    bg = "#000000",
    fg = "#bababa"
  },
  NotifyINFOBorder = {
    bg = "#000000",
    fg = "#003836"
  },
  NotifyINFOIcon = {
    fg = "#00bab4"
  },
  NotifyINFOTitle = {
    fg = "#00bab4"
  },
  NotifyTRACEBody = {
    bg = "#000000",
    fg = "#bababa"
  },
  NotifyTRACEBorder = {
    bg = "#000000",
    fg = "#32193d"
  },
  NotifyTRACEIcon = {
    fg = "#a654cc"
  },
  NotifyTRACETitle = {
    fg = "#a654cc"
  },
  NotifyWARNBody = {
    bg = "#000000",
    fg = "#bababa"
  },
  NotifyWARNBorder = {
    bg = "#000000",
    fg = "#4d4000"
  },
  NotifyWARNIcon = {
    fg = "#e3c017"
  },
  NotifyWARNTitle = {
    fg = "#e3c017"
  },
  Number = {
    fg = "#ff8800",
    italic = true
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#00aeff"
  },
  NvimTreeGitDeleted = {
    fg = "#e62727"
  },
  NvimTreeGitDirty = {
    fg = "#3d7bbd"
  },
  NvimTreeGitNew = {
    fg = "#66b280"
  },
  NvimTreeImageFile = {
    fg = "#959595"
  },
  NvimTreeIndentMarker = {
    fg = "#444444"
  },
  NvimTreeNormal = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  NvimTreeNormalNC = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  NvimTreeOpenedFile = {
    bg = "#1c1c1c"
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#00aeff"
  },
  NvimTreeSpecialFile = {
    fg = "#a654cc",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#00aeff"
  },
  NvimTreeWinSeparator = {
    bg = "#0c0c0c",
    fg = "#0c0c0c"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#00d4fd"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#ff8800"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#a654cc"
  },
  OctoStateChangesRequested = "DiagnosticVirtualTextWarn",
  OctoStateClosed = "DiagnosticVirtualTextError",
  OctoStateMerged = {
    bg = "#150b1a",
    fg = "#cf69ff"
  },
  OctoStateOpen = "DiagnosticVirtualTextHint",
  OctoStatePending = "DiagnosticVirtualTextWarn",
  OctoStatusColumn = {
    fg = "#00d4fd"
  },
  Operator = {
    fg = "#2feaea"
  },
  Pmenu = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  PmenuMatch = {
    bg = "#0c0c0c",
    fg = "#00d4fd"
  },
  PmenuMatchSel = {
    bg = "#363636",
    fg = "#00d4fd"
  },
  PmenuSbar = {
    bg = "#151515"
  },
  PmenuSel = {
    bg = "#363636"
  },
  PmenuThumb = {
    bg = "#444444"
  },
  PreProc = {
    fg = "#00fafa"
  },
  Question = {
    fg = "#00aeff"
  },
  QuickFixLine = {
    bg = "#003d5a",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#00aeff"
  },
  RainbowDelimiterCyan = {
    fg = "#00fafa"
  },
  RainbowDelimiterGreen = {
    fg = "#42b44a"
  },
  RainbowDelimiterOrange = {
    fg = "#ff8800"
  },
  RainbowDelimiterRed = {
    fg = "#ff2b2b"
  },
  RainbowDelimiterViolet = {
    fg = "#a654cc"
  },
  RainbowDelimiterYellow = {
    fg = "#e3c017"
  },
  ReferencesCount = {
    fg = "#a654cc"
  },
  ReferencesIcon = {
    fg = "#00aeff"
  },
  RenderMarkdownBullet = {
    fg = "#ff8800"
  },
  RenderMarkdownCode = {
    bg = "#0c0c0c"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#ff8800"
  },
  RenderMarkdownH1Bg = {
    bg = "#00111a"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#00aeff"
  },
  RenderMarkdownH2Bg = {
    bg = "#1a1500"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#b89c13"
  },
  RenderMarkdownH3Bg = {
    bg = "#081509"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#42b44a"
  },
  RenderMarkdownH4Bg = {
    bg = "#001312"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#00bab4"
  },
  RenderMarkdownH5Bg = {
    bg = "#150b1a"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#cf69ff"
  },
  RenderMarkdownH6Bg = {
    bg = "#110814"
  },
  RenderMarkdownH6Fg = {
    bold = true,
    fg = "#a654cc"
  },
  RenderMarkdownH7Bg = {
    bg = "#1a0e00"
  },
  RenderMarkdownH7Fg = {
    bold = true,
    fg = "#ff8800"
  },
  RenderMarkdownH8Bg = {
    bg = "#1a0404"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#ff2b2b"
  },
  RenderMarkdownTableHead = {
    fg = "#ff2b2b"
  },
  RenderMarkdownTableRow = {
    fg = "#ff8800"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#ff0f0f"
  },
  ScrollbarErrorHandle = {
    bg = "#1c1c1c",
    fg = "#ff0f0f"
  },
  ScrollbarHandle = {
    bg = "#1c1c1c",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#00bab4"
  },
  ScrollbarHintHandle = {
    bg = "#1c1c1c",
    fg = "#00bab4"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#00bab4"
  },
  ScrollbarInfoHandle = {
    bg = "#1c1c1c",
    fg = "#00bab4"
  },
  ScrollbarMisc = {
    bg = "NONE",
    fg = "#a654cc"
  },
  ScrollbarMiscHandle = {
    bg = "#1c1c1c",
    fg = "#a654cc"
  },
  ScrollbarSearch = {
    bg = "NONE",
    fg = "#ff8800"
  },
  ScrollbarSearchHandle = {
    bg = "#1c1c1c",
    fg = "#ff8800"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#e3c017"
  },
  ScrollbarWarnHandle = {
    bg = "#1c1c1c",
    fg = "#e3c017"
  },
  Search = {
    bg = "#007ab3",
    fg = "#bababa"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#66b280"
  },
  SidekickSignChange = {
    fg = "#3d7bbd"
  },
  SidekickSignDelete = {
    fg = "#e62727"
  },
  SignColumn = {
    bg = "#000000",
    fg = "#444444"
  },
  SignColumnSB = {
    bg = "#0c0c0c",
    fg = "#444444"
  },
  SnacksDashboardDesc = {
    fg = "#00fafa"
  },
  SnacksDashboardDir = {
    fg = "#555555"
  },
  SnacksDashboardFooter = {
    fg = "#00d4fd"
  },
  SnacksDashboardHeader = {
    fg = "#00aeff"
  },
  SnacksDashboardIcon = {
    fg = "#00d4fd"
  },
  SnacksDashboardKey = {
    fg = "#ff8800"
  },
  SnacksDashboardSpecial = {
    fg = "#a654cc"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#00d4fd"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#001519",
    fg = "#00d4fd"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#00d4fd"
  },
  SnacksIndent = {
    fg = "#444444",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#00aeff",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#e3c017",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#42b44a",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#00bab4",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#cf69ff",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#a654cc",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#ff8800",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#ff2b2b",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#00d4fd",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#e3c017"
  },
  SnacksInputIcon = {
    fg = "#00d4fd"
  },
  SnacksInputTitle = {
    fg = "#e3c017"
  },
  SnacksNotifierBorderDebug = {
    bg = "#000000",
    fg = "#292929"
  },
  SnacksNotifierBorderError = {
    bg = "#000000",
    fg = "#660606"
  },
  SnacksNotifierBorderInfo = {
    bg = "#000000",
    fg = "#004a48"
  },
  SnacksNotifierBorderTrace = {
    bg = "#000000",
    fg = "#422252"
  },
  SnacksNotifierBorderWarn = {
    bg = "#000000",
    fg = "#665500"
  },
  SnacksNotifierDebug = {
    bg = "#000000",
    fg = "#bababa"
  },
  SnacksNotifierError = {
    bg = "#000000",
    fg = "#bababa"
  },
  SnacksNotifierIconDebug = {
    fg = "#666666"
  },
  SnacksNotifierIconError = {
    fg = "#ff0f0f"
  },
  SnacksNotifierIconInfo = {
    fg = "#00bab4"
  },
  SnacksNotifierIconTrace = {
    fg = "#a654cc"
  },
  SnacksNotifierIconWarn = {
    fg = "#e3c017"
  },
  SnacksNotifierInfo = {
    bg = "#000000",
    fg = "#bababa"
  },
  SnacksNotifierTitleDebug = {
    fg = "#666666"
  },
  SnacksNotifierTitleError = {
    fg = "#ff0f0f"
  },
  SnacksNotifierTitleInfo = {
    fg = "#00bab4"
  },
  SnacksNotifierTitleTrace = {
    fg = "#a654cc"
  },
  SnacksNotifierTitleWarn = {
    fg = "#e3c017"
  },
  SnacksNotifierTrace = {
    bg = "#000000",
    fg = "#bababa"
  },
  SnacksNotifierWarn = {
    bg = "#000000",
    fg = "#bababa"
  },
  SnacksPickerBoxTitle = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  SnacksPickerInputBorder = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  SnacksPickerInputTitle = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  SnacksPickerPickWin = {
    bg = "#007ab3",
    bold = true,
    fg = "#bababa"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#bf4373",
    bold = true,
    fg = "#bababa"
  },
  SnacksPickerSelected = {
    fg = "#bf4373"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#001519",
    fg = "#00d4fd"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#000609",
    fg = "#555555"
  },
  SnacksProfilerIconInfo = {
    bg = "#00404c",
    fg = "#00d4fd"
  },
  SnacksProfilerIconTrace = {
    bg = "#00121b",
    fg = "#555555"
  },
  SnacksZenIcon = {
    fg = "#a654cc"
  },
  Sneak = {
    bg = "#cf69ff",
    fg = "#1c1c1c"
  },
  SneakScope = {
    bg = "#003d5a"
  },
  Special = {
    fg = "#00d4fd"
  },
  SpecialKey = {
    fg = "#555555"
  },
  SpellBad = {
    sp = "#ff0f0f",
    undercurl = true
  },
  SpellCap = {
    sp = "#e3c017",
    undercurl = true
  },
  SpellLocal = {
    sp = "#00bab4",
    undercurl = true
  },
  SpellRare = {
    sp = "#00bab4",
    undercurl = true
  },
  Statement = {
    fg = "#cf69ff"
  },
  StatusLine = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  StatusLineNC = {
    bg = "#0c0c0c",
    fg = "#444444"
  },
  String = {
    fg = "#42b44a"
  },
  Substitute = {
    bg = "#ff2b2b",
    fg = "#000000"
  },
  SupermavenSuggestion = {
    fg = "#4d4d4d"
  },
  TabLine = {
    bg = "#0c0c0c",
    fg = "#444444"
  },
  TabLineFill = {
    bg = "#000000"
  },
  TabLineSel = {
    bg = "#00aeff",
    fg = "#000000"
  },
  TargetWord = {
    fg = "#00fafa"
  },
  TelescopeBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  TelescopeNormal = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  TelescopePromptBorder = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  TelescopePromptTitle = {
    bg = "#0c0c0c",
    fg = "#ff8800"
  },
  TelescopeResultsComment = {
    fg = "#555555"
  },
  Title = {
    bold = true,
    fg = "#00aeff"
  },
  Todo = {
    bg = "#e3c017",
    fg = "#000000"
  },
  TreesitterContext = {
    bg = "#363636"
  },
  TroubleCount = {
    bg = "#444444",
    fg = "#cf69ff"
  },
  TroubleNormal = {
    bg = "#0c0c0c",
    fg = "#bababa"
  },
  TroubleText = {
    fg = "#959595"
  },
  Type = {
    fg = "#e3c017"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#444444"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#e3c017"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#00aeff"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#b89c13"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#42b44a"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#00bab4"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#cf69ff"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#a654cc"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#ff8800"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#ff2b2b"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#e3c017"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#00aeff"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#ff8800"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#00aeff"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#42b44a"
  },
  Visual = {
    bg = "#003d5a"
  },
  VisualNOS = {
    bg = "#003d5a"
  },
  WarningMsg = {
    fg = "#e3c017"
  },
  WhichKey = {
    fg = "#00fafa"
  },
  WhichKeyDesc = {
    fg = "#cf69ff"
  },
  WhichKeyGroup = {
    fg = "#00aeff"
  },
  WhichKeyNormal = {
    bg = "#0c0c0c"
  },
  WhichKeySeparator = {
    fg = "#666666"
  },
  WhichKeyValue = {
    fg = "#7a7a7a"
  },
  Whitespace = {
    fg = "#444444"
  },
  WildMenu = {
    bg = "#003d5a"
  },
  WinBar = "StatusLine",
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#444444"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#001312",
    fg = "#00bab4"
  },
  debugPC = {
    bg = "#0c0c0c"
  },
  diffAdded = {
    bg = "#002826",
    fg = "#66b280"
  },
  diffChanged = {
    bg = "#00090d",
    fg = "#3d7bbd"
  },
  diffFile = {
    fg = "#00aeff"
  },
  diffIndexLine = {
    fg = "#cf69ff"
  },
  diffLine = {
    fg = "#666666"
  },
  diffNewFile = {
    bg = "#002826",
    fg = "#00d4fd"
  },
  diffOldFile = {
    bg = "#400404",
    fg = "#00d4fd"
  },
  diffRemoved = {
    bg = "#400404",
    fg = "#e62727"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#ff0f0f"
  },
  healthSuccess = {
    fg = "#2fbab6"
  },
  healthWarning = {
    fg = "#e3c017"
  },
  helpCommand = {
    bg = "#4d4d4d",
    fg = "#00aeff"
  },
  helpExample = {
    fg = "#666666"
  },
  htmlH1 = {
    bold = true,
    fg = "#cf69ff"
  },
  htmlH2 = {
    bold = true,
    fg = "#00aeff"
  },
  illuminatedCurWord = {
    bg = "#444444"
  },
  illuminatedWord = {
    bg = "#444444"
  },
  lCursor = {
    bg = "#bababa",
    fg = "#000000"
  },
  qfFileName = {
    fg = "#00aeff"
  },
  qfLineNr = {
    fg = "#7a7a7a"
  }
}
