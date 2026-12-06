local colors = {
  _name = "eye_bleeding",
  bg = "#000000",
  bg_dark = "#0c0c0c",
  bg_dark1 = "#060606",
  bg_float = "#0c0c0c",
  bg_highlight = "#1c1c1c",
  bg_popup = "#0c0c0c",
  bg_search = "#00628f",
  bg_sidebar = "#0c0c0c",
  bg_statusline = "#0c0c0c",
  bg_visual = "#003d5a",
  black = "#000000",
  blue = "#007eb8",
  blue0 = "#00628f",
  blue1 = "#0099b6",
  blue2 = "#008682",
  blue5 = "#22a9a9",
  blue6 = "#61a6a6",
  blue7 = "#003147",
  border = "#272727",
  border_highlight = "#0088a2",
  comment = "#5c5c5c",
  cyan = "#00b4b4",
  dark3 = "#323232",
  dark5 = "#464646",
  diff = {
    add = "#00201e",
    change = "#00070a",
    delete = "#330303",
    text = "#003147"
  },
  error = "#901616",
  fg = "#828282",
  fg_dark = "#777777",
  fg_float = "#828282",
  fg_gutter = "#272727",
  fg_sidebar = "#777777",
  git = {
    add = "#4a805c",
    change = "#2c5988",
    delete = "#b81f1f",
    ignore = "#323232"
  },
  green = "#2f8236",
  green1 = "#269592",
  green2 = "#007e7a",
  hint = "#008682",
  info = "#008682",
  magenta = "#954cb8",
  magenta2 = "#99365c",
  none = "NONE",
  orange = "#b86200",
  purple = "#8543a3",
  rainbow = { "#007eb8", "#a38a11", "#2f8236", "#008682", "#954cb8", "#8543a3", "#b86200", "#901616" },
  red = "#901616",
  red1 = "#901616",
  teal = "#008682",
  terminal = {
    black = "#000000",
    black_bright = "#2c2c2c",
    blue = "#007eb8",
    blue_bright = "#4c95cc",
    cyan = "#00b4b4",
    cyan_bright = "#82cccc",
    green = "#2f8236",
    green_bright = "#00ba24",
    magenta = "#954cb8",
    magenta_bright = "#aa67cc",
    red = "#901616",
    red_bright = "#cc4444",
    white = "#777777",
    white_bright = "#828282",
    yellow = "#a38a11",
    yellow_bright = "#ccb67e"
  },
  terminal_black = "#2c2c2c",
  todo = "#007eb8",
  warning = "#a38a11",
  yellow = "#a38a11"
}

local highlights = {
  ["@annotation"] = "PreProc",
  ["@attribute"] = {
    fg = "#568112"
  },
  ["@attribute.builtin"] = {
    bold = true
  },
  ["@boolean"] = {
    bold = true,
    fg = "#b86200"
  },
  ["@character"] = "Character",
  ["@character.printf"] = "SpecialChar",
  ["@character.special"] = "SpecialChar",
  ["@comment"] = {
    fg = "#5c5c5c",
    italic = true
  },
  ["@comment.documentation"] = {
    fg = "#5c5c5c",
    italic = true,
    nocombine = true
  },
  ["@comment.error"] = {
    bold = true,
    fg = "#901616"
  },
  ["@comment.hint"] = {
    fg = "#008682"
  },
  ["@comment.info"] = {
    fg = "#008682"
  },
  ["@comment.luadoc"] = "@comment",
  ["@comment.note"] = {
    bold = true,
    fg = "#6b6b6b"
  },
  ["@comment.todo"] = {
    bold = true,
    fg = "#008682"
  },
  ["@comment.warning"] = {
    bold = true,
    fg = "#a74e00"
  },
  ["@constant"] = {
    fg = "#866342"
  },
  ["@constant.builtin"] = {
    bold = true,
    fg = "#2f8236"
  },
  ["@constant.builtin.luadoc"] = "@comment",
  ["@constant.comment"] = "@comment",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#a38a11",
    italic = true,
    nocombine = true
  },
  ["@constructor.lua"] = {
    fg = "#954cb8"
  },
  ["@constructor.tsx"] = {
    fg = "#0099b6"
  },
  ["@diff.delta"] = "DiffChange",
  ["@diff.minus"] = "DiffDelete",
  ["@diff.plus"] = "DiffAdd",
  ["@function"] = {
    fg = "#2f8236",
    nocombine = true
  },
  ["@function.builtin"] = {
    bold = true,
    fg = "#2a722f"
  },
  ["@function.builtin.dunder"] = {
    bold = true,
    fg = "#2f8236",
    nocombine = true
  },
  ["@function.builtin.dunder.call"] = {
    bold = true,
    fg = "#2f8236",
    italic = true,
    nocombine = true
  },
  ["@function.call"] = {
    fg = "#2f8236",
    italic = true,
    nocombine = true
  },
  ["@function.jsdoc"] = "@comment",
  ["@function.macro"] = {
    fg = "#901616",
    nocombine = true
  },
  ["@function.macro.builtin"] = {
    bold = true,
    fg = "#901616",
    nocombine = true
  },
  ["@function.macro.luadoc"] = "@comment",
  ["@function.method"] = {
    fg = "#2f8236",
    nocombine = true
  },
  ["@function.method.call"] = {
    fg = "#2f8236",
    italic = true,
    nocombine = true
  },
  ["@keyword"] = {
    bold = true
  },
  ["@keyword.conditional"] = {
    bold = true,
    fg = "#6a3ea6"
  },
  ["@keyword.coroutine"] = {
    bold = true,
    fg = "#74861a"
  },
  ["@keyword.coroutine.luadoc"] = "@comment",
  ["@keyword.debug"] = {
    bold = true,
    fg = "#b86200"
  },
  ["@keyword.directive"] = {
    bold = true,
    fg = "#00b4b4"
  },
  ["@keyword.directive.define"] = {
    bold = true,
    fg = "#00b4b4"
  },
  ["@keyword.exception"] = {
    bold = true,
    fg = "#901616"
  },
  ["@keyword.function"] = {
    bold = true,
    fg = "#2f8236"
  },
  ["@keyword.function.luadoc"] = "@comment",
  ["@keyword.import"] = {
    bold = true,
    fg = "#4a805c"
  },
  ["@keyword.import.luadoc"] = "@comment",
  ["@keyword.jsdoc"] = "@comment",
  ["@keyword.luadoc"] = "@comment",
  ["@keyword.modifier.luadoc"] = "@comment",
  ["@keyword.operator"] = {
    bold = true,
    fg = "#954cb8"
  },
  ["@keyword.repeat"] = {
    bold = true,
    fg = "#954cb8"
  },
  ["@keyword.return"] = {
    bold = true,
    fg = "#8e146e"
  },
  ["@keyword.return.luadoc"] = "@comment",
  ["@keyword.storage"] = {
    bold = true,
    fg = "#85700e"
  },
  ["@keyword.type"] = {
    bold = true,
    fg = "#85700e"
  },
  ["@label"] = {
    fg = "#007eb8"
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
    sp = "#901616",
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
    bg = "#000e15",
    bold = true,
    fg = "#005f8c"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#151100",
    bold = true,
    fg = "#85700e"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#061107",
    bold = true,
    fg = "#2f8236"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#000f0e",
    bold = true,
    fg = "#008682"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#110915",
    bold = true,
    fg = "#954cb8"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#0e0610",
    bold = true,
    fg = "#8543a3"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#150b00",
    bold = true,
    fg = "#b86200"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#150303",
    bold = true,
    fg = "#901616"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#008682"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#22a9a9"
  },
  ["@markup.list.checked"] = {
    fg = "#269592"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#b86200"
  },
  ["@markup.list.unchecked"] = {
    fg = "#007eb8"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#2c2c2c",
    fg = "#007eb8"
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
    fg = "#828282",
    nocombine = true
  },
  ["@module.builtin"] = {
    bold = true,
    fg = "#6b6b6b",
    nocombine = true
  },
  ["@module.luadoc"] = "@comment",
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {
    fg = "#828282",
    nocombine = true
  },
  ["@number"] = "Number",
  ["@number.comment"] = "@comment",
  ["@number.float"] = "Float",
  ["@number.luadoc"] = "@comment",
  ["@operator"] = {
    fg = "#22a9a9"
  },
  ["@operator.luadoc"] = "@comment",
  ["@property"] = {
    fg = "#828282",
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
    fg = "#22a9a9"
  },
  ["@punctuation.delimiter.comment"] = "@comment",
  ["@punctuation.delimiter.jsdoc"] = "@comment",
  ["@punctuation.delimiter.luadoc"] = "@comment",
  ["@punctuation.special"] = {
    fg = "#22a9a9"
  },
  ["@punctuation.special.luadoc"] = "@comment",
  ["@punctuation.special.markdown"] = {
    fg = "#b86200"
  },
  ["@string"] = {
    fg = "#007eb8",
    italic = true
  },
  ["@string.documentation"] = {
    fg = "#4c6e3b",
    italic = true
  },
  ["@string.escape"] = {
    fg = "#954cb8"
  },
  ["@string.luadoc"] = "@comment",
  ["@string.regexp"] = {
    fg = "#b8406e"
  },
  ["@string.special.path.luadoc"] = "@comment",
  ["@string.special.url.comment"] = "@comment",
  ["@tag"] = "Label",
  ["@tag.attribute"] = {
    fg = "#269592"
  },
  ["@tag.builtin"] = {
    bold = true,
    fg = "#0099b6"
  },
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#00628f"
  },
  ["@tag.javascript"] = {
    fg = "#901616",
    nocombine = true
  },
  ["@tag.tsx"] = {
    fg = "#901616",
    nocombine = true
  },
  ["@type"] = {
    fg = "#a38a11",
    nocombine = true
  },
  ["@type.builtin"] = {
    bold = true,
    fg = "#85700e",
    nocombine = true
  },
  ["@type.builtin.luadoc"] = "@comment",
  ["@type.definition"] = {
    fg = "#a38a11",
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
    fg = "#6b6b6b",
    nocombine = true
  },
  ["@variable.builtin.dunder.invalid"] = {
    fg = "#901616",
    nocombine = true,
    strikethrough = true
  },
  ["@variable.builtin.luadoc"] = "@comment",
  ["@variable.jsdoc"] = "@comment",
  ["@variable.luadoc"] = "@comment",
  ["@variable.member"] = {
    fg = "#828282",
    nocombine = true
  },
  ["@variable.member.luadoc"] = "@comment",
  ["@variable.parameter"] = {
    fg = "#828282",
    nocombine = true
  },
  ["@variable.parameter.builtin"] = {
    bold = true,
    fg = "#6b6b6b",
    nocombine = true
  },
  ["@variable.parameter.jsdoc"] = "@comment",
  ["@variable.parameter.luadoc"] = "@comment",
  ALEErrorSign = {
    fg = "#901616"
  },
  ALEWarningSign = {
    fg = "#a38a11"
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
    fg = "#272727"
  },
  AerialInterfaceIcon = "LspKindInterface",
  AerialKeyIcon = "LspKindKey",
  AerialKeywordIcon = "LspKindKeyword",
  AerialLine = {
    bg = "#000506",
    fg = "#323232"
  },
  AerialMethodIcon = "LspKindMethod",
  AerialModuleIcon = "LspKindModule",
  AerialNamespaceIcon = "LspKindNamespace",
  AerialNormal = {
    bg = "NONE",
    fg = "#828282"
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
    fg = "#00b4b4"
  },
  AlphaFooter = {
    fg = "#0099b6"
  },
  AlphaHeader = {
    fg = "#007eb8"
  },
  AlphaHeaderLabel = {
    fg = "#b86200"
  },
  AlphaShortcut = {
    fg = "#b86200"
  },
  BlinkCmpDoc = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  BlinkCmpDocBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  BlinkCmpGhostText = {
    fg = "#2c2c2c"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#008682"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#008682"
  },
  BlinkCmpKindDefault = {
    bg = "NONE",
    fg = "#777777"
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
    fg = "#008682"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#008682"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#828282"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#272727",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#0099b6"
  },
  BlinkCmpMenu = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  BlinkCmpMenuBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  BlinkCmpSignatureHelp = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  Bold = {
    bold = true,
    fg = "#6b6b6b"
  },
  BufferAlternate = {
    bg = "#272727",
    fg = "#828282"
  },
  BufferAlternateADDED = {
    bg = "#272727",
    fg = "#4a805c"
  },
  BufferAlternateCHANGED = {
    bg = "#272727",
    fg = "#2c5988"
  },
  BufferAlternateDELETED = {
    bg = "#272727",
    fg = "#b81f1f"
  },
  BufferAlternateERROR = {
    bg = "#272727",
    fg = "#901616"
  },
  BufferAlternateHINT = {
    bg = "#272727",
    fg = "#008682"
  },
  BufferAlternateINFO = {
    bg = "#272727",
    fg = "#008682"
  },
  BufferAlternateIndex = {
    bg = "#272727",
    fg = "#008682"
  },
  BufferAlternateMod = {
    bg = "#272727",
    fg = "#a38a11"
  },
  BufferAlternateSign = {
    bg = "#272727",
    fg = "#008682"
  },
  BufferAlternateTarget = {
    bg = "#272727",
    fg = "#901616"
  },
  BufferAlternateWARN = {
    bg = "#272727",
    fg = "#a38a11"
  },
  BufferCurrent = {
    bg = "#000000",
    fg = "#828282"
  },
  BufferCurrentADDED = {
    bg = "#000000",
    fg = "#4a805c"
  },
  BufferCurrentCHANGED = {
    bg = "#000000",
    fg = "#2c5988"
  },
  BufferCurrentDELETED = {
    bg = "#000000",
    fg = "#b81f1f"
  },
  BufferCurrentERROR = {
    bg = "#000000",
    fg = "#901616"
  },
  BufferCurrentHINT = {
    bg = "#000000",
    fg = "#008682"
  },
  BufferCurrentINFO = {
    bg = "#000000",
    fg = "#008682"
  },
  BufferCurrentIndex = {
    bg = "#000000",
    fg = "#008682"
  },
  BufferCurrentMod = {
    bg = "#000000",
    fg = "#a38a11"
  },
  BufferCurrentSign = {
    bg = "#000000",
    fg = "#000000"
  },
  BufferCurrentTarget = {
    bg = "#000000",
    fg = "#901616"
  },
  BufferCurrentWARN = {
    bg = "#000000",
    fg = "#a38a11"
  },
  BufferInactive = {
    bg = "#090909",
    fg = "#4e4e4e"
  },
  BufferInactiveADDED = {
    bg = "#090909",
    fg = "#427252"
  },
  BufferInactiveCHANGED = {
    bg = "#090909",
    fg = "#274e79"
  },
  BufferInactiveDELETED = {
    bg = "#090909",
    fg = "#931919"
  },
  BufferInactiveERROR = {
    bg = "#090909",
    fg = "#a30a0a"
  },
  BufferInactiveHINT = {
    bg = "#090909",
    fg = "#007773"
  },
  BufferInactiveINFO = {
    bg = "#090909",
    fg = "#007773"
  },
  BufferInactiveIndex = {
    bg = "#090909",
    fg = "#464646"
  },
  BufferInactiveMod = {
    bg = "#090909",
    fg = "#a38800"
  },
  BufferInactiveSign = {
    bg = "#090909",
    fg = "#000000"
  },
  BufferInactiveTarget = {
    bg = "#090909",
    fg = "#901616"
  },
  BufferInactiveWARN = {
    bg = "#090909",
    fg = "#a38800"
  },
  BufferLineIndicatorSelected = {
    fg = "#2c5988"
  },
  BufferOffset = {
    bg = "#0c0c0c",
    fg = "#464646"
  },
  BufferTabpageFill = {
    bg = "#121212",
    fg = "#464646"
  },
  BufferTabpages = {
    bg = "#0c0c0c",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  BufferVisibleADDED = {
    bg = "#0c0c0c",
    fg = "#4a805c"
  },
  BufferVisibleCHANGED = {
    bg = "#0c0c0c",
    fg = "#2c5988"
  },
  BufferVisibleDELETED = {
    bg = "#0c0c0c",
    fg = "#b81f1f"
  },
  BufferVisibleERROR = {
    bg = "#0c0c0c",
    fg = "#901616"
  },
  BufferVisibleHINT = {
    bg = "#0c0c0c",
    fg = "#008682"
  },
  BufferVisibleINFO = {
    bg = "#0c0c0c",
    fg = "#008682"
  },
  BufferVisibleIndex = {
    bg = "#0c0c0c",
    fg = "#008682"
  },
  BufferVisibleMod = {
    bg = "#0c0c0c",
    fg = "#a38a11"
  },
  BufferVisibleSign = {
    bg = "#0c0c0c",
    fg = "#008682"
  },
  BufferVisibleTarget = {
    bg = "#0c0c0c",
    fg = "#901616"
  },
  BufferVisibleWARN = {
    bg = "#0c0c0c",
    fg = "#a38a11"
  },
  Character = {
    fg = "#2f8236"
  },
  CmpDocumentation = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  CmpDocumentationBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  CmpGhostText = {
    fg = "#2c2c2c"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#828282"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#272727",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#0099b6"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#0099b6"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindCodeium = {
    bg = "NONE",
    fg = "#008682"
  },
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindCopilot = {
    bg = "NONE",
    fg = "#008682"
  },
  CmpItemKindDefault = {
    bg = "NONE",
    fg = "#777777"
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
    fg = "#008682"
  },
  CmpItemKindTabNine = {
    bg = "NONE",
    fg = "#008682"
  },
  CmpItemKindText = "LspKindText",
  CmpItemKindTypeParameter = "LspKindTypeParameter",
  CmpItemKindUnit = "LspKindUnit",
  CmpItemKindValue = "LspKindValue",
  CmpItemKindVariable = "LspKindVariable",
  CmpItemMenu = {
    bg = "NONE",
    fg = "#5c5c5c"
  },
  CodeBlock = {
    bg = "#0c0c0c"
  },
  CodeiumSuggestion = {
    fg = "#2c2c2c"
  },
  ColorColumn = {
    bg = "#1c1c1c"
  },
  Comment = {
    fg = "#5c5c5c",
    italic = true
  },
  ComplHint = {
    fg = "#2c2c2c"
  },
  Conceal = {
    fg = "#464646"
  },
  Constant = {
    fg = "#b86200"
  },
  CopilotAnnotation = {
    fg = "#2c2c2c"
  },
  CopilotSuggestion = {
    fg = "#2c2c2c"
  },
  CurSearch = {
    bg = "#020d0a"
  },
  Cursor = {
    bg = "#828282",
    fg = "#000000"
  },
  CursorColumn = {
    bg = "#1c1c1c"
  },
  CursorIM = {
    bg = "#828282",
    fg = "#000000"
  },
  CursorLine = {
    bg = "#030405"
  },
  CursorLineNr = {
    bold = true,
    fg = "#b86200"
  },
  DapStoppedLine = {
    bg = "#151100"
  },
  DashboardDesc = {
    fg = "#00b4b4"
  },
  DashboardFiles = {
    fg = "#007eb8"
  },
  DashboardFooter = {
    fg = "#0099b6"
  },
  DashboardHeader = {
    fg = "#007eb8"
  },
  DashboardIcon = {
    fg = "#00b4b4"
  },
  DashboardKey = {
    fg = "#b86200"
  },
  DashboardMruIcon = {
    fg = "#8543a3"
  },
  DashboardMruTitle = {
    fg = "#00b4b4"
  },
  DashboardProjectIcon = {
    fg = "#a38a11"
  },
  DashboardProjectTitle = {
    fg = "#00b4b4"
  },
  DashboardProjectTitleIcon = {
    fg = "#b86200"
  },
  DashboardShortCut = {
    fg = "#00b4b4"
  },
  DashboardShortCutIcon = {
    fg = "#954cb8"
  },
  Debug = {
    fg = "#b86200"
  },
  DefinitionCount = {
    fg = "#8543a3"
  },
  DefinitionIcon = {
    fg = "#007eb8"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#901616"
  },
  DiagnosticHint = {
    fg = "#008682"
  },
  DiagnosticInfo = {
    fg = "#008682"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#901616",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#008682",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#008682",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#a38a11",
    undercurl = true
  },
  DiagnosticUnnecessary = {},
  DiagnosticVirtualTextError = {
    fg = "#901616",
    italic = true,
    underdotted = true
  },
  DiagnosticVirtualTextHint = {
    fg = "#008682",
    italic = true,
    underdotted = true
  },
  DiagnosticVirtualTextInfo = {
    fg = "#008682",
    italic = true,
    underdotted = true
  },
  DiagnosticVirtualTextWarn = {
    fg = "#a38a11",
    italic = true,
    underdotted = true
  },
  DiagnosticWarn = {
    fg = "#a38a11"
  },
  DiagnosticWarning = "DiagnosticWarn",
  DiffAdd = {
    bg = "#00201e"
  },
  DiffChange = {
    bg = "#00070a"
  },
  DiffDelete = {
    bg = "#330303"
  },
  DiffText = {
    bg = "#003147"
  },
  Directory = {
    fg = "#007eb8"
  },
  EndOfBuffer = {
    fg = "#000000"
  },
  Error = {
    fg = "#901616"
  },
  ErrorMsg = {
    fg = "#901616"
  },
  FlashBackdrop = {
    fg = "#323232"
  },
  FlashLabel = {
    bg = "#99365c",
    bold = true,
    fg = "#6b6b6b"
  },
  Float = "Number",
  FloatBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  FloatTitle = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  FoldColumn = {
    bg = "#000000",
    fg = "#5c5c5c"
  },
  Folded = {
    bg = "#272727",
    fg = "#007eb8"
  },
  Foo = {
    bg = "#99365c",
    fg = "#828282"
  },
  Function = {
    fg = "#007eb8"
  },
  FzfLuaBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  FzfLuaCursor = "IncSearch",
  FzfLuaDirPart = {
    fg = "#777777"
  },
  FzfLuaFilePart = "FzfLuaFzfNormal",
  FzfLuaFzfCursorLine = "Visual",
  FzfLuaFzfNormal = {
    fg = "#828282"
  },
  FzfLuaFzfPointer = {
    fg = "#99365c"
  },
  FzfLuaFzfSeparator = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  FzfLuaTitle = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  GitGutterAdd = {
    fg = "#4a805c"
  },
  GitGutterAddLineNr = {
    fg = "#4a805c"
  },
  GitGutterChange = {
    fg = "#2c5988"
  },
  GitGutterChangeLineNr = {
    fg = "#2c5988"
  },
  GitGutterDelete = {
    fg = "#b81f1f"
  },
  GitGutterDeleteLineNr = {
    fg = "#b81f1f"
  },
  GitSignsAdd = {
    fg = "#4a805c"
  },
  GitSignsChange = {
    fg = "#2c5988"
  },
  GitSignsDelete = {
    fg = "#b81f1f"
  },
  GlyphPalette1 = {
    fg = "#901616"
  },
  GlyphPalette2 = {
    fg = "#2f8236"
  },
  GlyphPalette3 = {
    fg = "#a38a11"
  },
  GlyphPalette4 = {
    fg = "#007eb8"
  },
  GlyphPalette6 = {
    fg = "#269592"
  },
  GlyphPalette7 = {
    fg = "#828282"
  },
  GlyphPalette9 = {
    fg = "#901616"
  },
  GrugFarHelpHeader = {
    fg = "#5c5c5c"
  },
  GrugFarHelpHeaderKey = {
    fg = "#00b4b4"
  },
  GrugFarInputLabel = {
    fg = "#0099b6"
  },
  GrugFarInputPlaceholder = {
    fg = "#323232"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#2c5988"
  },
  GrugFarResultsHeader = {
    fg = "#b86200"
  },
  GrugFarResultsLineColumn = {
    fg = "#323232"
  },
  GrugFarResultsLineNo = {
    fg = "#323232"
  },
  GrugFarResultsMatch = {
    bg = "#901616",
    fg = "#000000"
  },
  GrugFarResultsStats = {
    fg = "#007eb8"
  },
  Headline = "Headline1",
  Headline1 = {
    bg = "#00070a"
  },
  Headline2 = {
    bg = "#0a0900"
  },
  Headline3 = {
    bg = "#030903"
  },
  Headline4 = {
    bg = "#000707"
  },
  Headline5 = {
    bg = "#08040a"
  },
  Headline6 = {
    bg = "#060308"
  },
  Headline7 = {
    bg = "#0a0600"
  },
  Headline8 = {
    bg = "#0a0202"
  },
  HopNextKey = {
    bold = true,
    fg = "#99365c"
  },
  HopNextKey1 = {
    bold = true,
    fg = "#008682"
  },
  HopNextKey2 = {
    fg = "#005a56"
  },
  HopUnmatched = {
    fg = "#323232"
  },
  IblIndent = {
    fg = "#060606",
    nocombine = true
  },
  IblScope = {
    fg = "#252525",
    nocombine = true
  },
  Identifier = {
    fg = "#954cb8"
  },
  IlluminatedWordRead = {
    bg = "#040608"
  },
  IlluminatedWordText = {
    bg = "#040608"
  },
  IlluminatedWordWrite = {
    bg = "#040608"
  },
  IncSearch = {
    bg = "#866342",
    fg = "#000000"
  },
  IndentBlanklineChar = {
    fg = "#060606",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#252525",
    nocombine = true
  },
  IndentLine = {
    fg = "#060606",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#252525",
    nocombine = true
  },
  Italic = {
    fg = "#828282",
    italic = true
  },
  Keyword = {
    fg = "#00b4b4"
  },
  LazyProgressDone = {
    bold = true,
    fg = "#99365c"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#272727"
  },
  LeapBackdrop = {
    fg = "#323232"
  },
  LeapLabel = {
    bold = true,
    fg = "#99365c"
  },
  LeapMatch = {
    bg = "#99365c",
    bold = true,
    fg = "#6b6b6b"
  },
  LineNr = {
    fg = "#272727"
  },
  LineNrAbove = {
    fg = "#272727"
  },
  LineNrBelow = {
    fg = "#272727"
  },
  LspCodeLens = {
    fg = "#5c5c5c"
  },
  LspFloatWinBorder = {
    fg = "#0088a2"
  },
  LspFloatWinNormal = {
    bg = "#0c0c0c"
  },
  LspInfoBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  LspInlayHint = {
    fg = "#323232",
    italic = true,
    underdotted = true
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
    bg = "#040608"
  },
  LspReferenceText = {
    bg = "#040608"
  },
  LspReferenceWrite = {
    bg = "#040608"
  },
  LspSagaBorderTitle = {
    fg = "#00b4b4"
  },
  LspSagaCodeActionBorder = {
    fg = "#007eb8"
  },
  LspSagaCodeActionContent = {
    fg = "#8543a3"
  },
  LspSagaCodeActionTitle = {
    fg = "#0099b6"
  },
  LspSagaDefPreviewBorder = {
    fg = "#2f8236"
  },
  LspSagaFinderSelection = {
    fg = "#0f0000"
  },
  LspSagaHoverBorder = {
    fg = "#007eb8"
  },
  LspSagaRenameBorder = {
    fg = "#2f8236"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#901616"
  },
  LspSignatureActiveParameter = {
    bg = "#050000",
    bold = true
  },
  MatchParen = {
    bold = true,
    fg = "#b86200"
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
    bg = "#040608"
  },
  MiniCursorwordCurrent = {
    bg = "#040608"
  },
  MiniDepsChangeAdded = "diffAdded",
  MiniDepsChangeRemoved = "diffRemoved",
  MiniDepsHint = "DiagnosticHint",
  MiniDepsInfo = "DiagnosticInfo",
  MiniDepsMsgBreaking = "DiagnosticWarn",
  MiniDepsPlaceholder = "Comment",
  MiniDepsTitle = "Title",
  MiniDepsTitleError = {
    bg = "#b81f1f",
    fg = "#000000"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#4a805c",
    fg = "#000000"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#4a805c"
  },
  MiniDiffSignChange = {
    fg = "#2c5988"
  },
  MiniDiffSignDelete = {
    fg = "#b81f1f"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#828282"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#0c0c0c",
    bold = true,
    fg = "#0088a2"
  },
  MiniHipatternsFixme = {
    bg = "#901616",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsHack = {
    bg = "#85700e",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsNote = {
    bg = "#008682",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsTodo = {
    bg = "#008682",
    bold = true,
    fg = "#000000"
  },
  MiniIconsAzure = {
    fg = "#008682"
  },
  MiniIconsBlue = {
    fg = "#007eb8"
  },
  MiniIconsCyan = {
    fg = "#008682"
  },
  MiniIconsGreen = {
    fg = "#2f8236"
  },
  MiniIconsGrey = {
    fg = "#828282"
  },
  MiniIconsOrange = {
    fg = "#b86200"
  },
  MiniIconsPurple = {
    fg = "#8543a3"
  },
  MiniIconsRed = {
    fg = "#901616"
  },
  MiniIconsYellow = {
    fg = "#a38a11"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#252525",
    nocombine = true
  },
  MiniJump = {
    bg = "#99365c",
    fg = "#cccccc"
  },
  MiniJump2dDim = "Comment",
  MiniJump2dSpot = {
    bold = true,
    fg = "#99365c",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#0c0c0c",
    fg = "#008682",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#b86200",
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
    fg = "#008682"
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
    fg = "#008682"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#a38a11",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#007eb8"
  },
  MiniStarterInactive = {
    fg = "#5c5c5c",
    italic = true
  },
  MiniStarterItem = {
    bg = "#000000",
    fg = "#828282"
  },
  MiniStarterItemBullet = {
    fg = "#0088a2"
  },
  MiniStarterItemPrefix = {
    fg = "#a38a11"
  },
  MiniStarterQuery = {
    fg = "#008682"
  },
  MiniStarterSection = {
    fg = "#0099b6"
  },
  MiniStatuslineDevinfo = {
    bg = "#272727",
    fg = "#777777"
  },
  MiniStatuslineFileinfo = {
    bg = "#272727",
    fg = "#777777"
  },
  MiniStatuslineFilename = {
    bg = "#1c1c1c",
    fg = "#777777"
  },
  MiniStatuslineInactive = {
    bg = "#0c0c0c",
    fg = "#007eb8"
  },
  MiniStatuslineModeCommand = {
    bg = "#85700e",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeInsert = {
    bg = "#2f8236",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeNormal = {
    bg = "#005f8c",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeOther = {
    bg = "#008682",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeReplace = {
    bg = "#901616",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeVisual = {
    bg = "#954cb8",
    bold = true,
    fg = "#000000"
  },
  MiniSurround = {
    bg = "#b86200",
    fg = "#000000"
  },
  MiniTablineCurrent = {
    bg = "#272727",
    fg = "#828282"
  },
  MiniTablineFill = {
    bg = "#000000"
  },
  MiniTablineHidden = {
    bg = "#0c0c0c",
    fg = "#464646"
  },
  MiniTablineModifiedCurrent = {
    bg = "#272727",
    fg = "#a38a11"
  },
  MiniTablineModifiedHidden = {
    bg = "#0c0c0c",
    fg = "#8f7700"
  },
  MiniTablineModifiedVisible = {
    bg = "#0c0c0c",
    fg = "#a38a11"
  },
  MiniTablineTabpagesection = {
    bg = "#272727",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#901616"
  },
  MiniTestPass = {
    bold = true,
    fg = "#2f8236"
  },
  MiniTrailspace = {
    bg = "#901616"
  },
  ModeMsg = {
    bold = true,
    fg = "#777777"
  },
  MoreMsg = {
    fg = "#007eb8"
  },
  MsgArea = {
    fg = "#777777"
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
    fg = "#828282"
  },
  NavicText = {
    bg = "NONE",
    fg = "#828282"
  },
  NeoTreeDimText = {
    fg = "#272727"
  },
  NeoTreeFileName = {
    fg = "#777777"
  },
  NeoTreeGitModified = {
    fg = "#b86200"
  },
  NeoTreeGitStaged = {
    fg = "#269592"
  },
  NeoTreeGitUntracked = {
    fg = "#954cb8"
  },
  NeoTreeNormal = {
    bg = "#0c0c0c",
    fg = "#777777"
  },
  NeoTreeNormalNC = {
    bg = "#0c0c0c",
    fg = "#777777"
  },
  NeoTreeTabActive = {
    bg = "#0c0c0c",
    bold = true,
    fg = "#005f8c"
  },
  NeoTreeTabInactive = {
    bg = "#080808",
    fg = "#323232"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#0c0c0c",
    fg = "#007eb8"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#080808",
    fg = "#000000"
  },
  NeogitBranch = {
    fg = "#954cb8"
  },
  NeogitDiffAddHighlight = {
    bg = "#00201e",
    fg = "#4a805c"
  },
  NeogitDiffContextHighlight = {
    bg = "#1b1b1b",
    fg = "#777777"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#330303",
    fg = "#b81f1f"
  },
  NeogitHunkHeader = {
    bg = "#1c1c1c",
    fg = "#828282"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#272727",
    fg = "#007eb8"
  },
  NeogitRemote = {
    fg = "#8543a3"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#8543a3"
  },
  NeotestBorder = {
    fg = "#007eb8"
  },
  NeotestDir = {
    fg = "#007eb8"
  },
  NeotestExpandMarker = {
    fg = "#777777"
  },
  NeotestFailed = {
    fg = "#901616"
  },
  NeotestFile = {
    fg = "#008682"
  },
  NeotestFocused = {
    fg = "#a38a11"
  },
  NeotestIndent = {
    fg = "#777777"
  },
  NeotestMarked = {
    fg = "#007eb8"
  },
  NeotestNamespace = {
    fg = "#007e7a"
  },
  NeotestPassed = {
    fg = "#2f8236"
  },
  NeotestRunning = {
    fg = "#a38a11"
  },
  NeotestSkipped = {
    fg = "#007eb8"
  },
  NeotestTarget = {
    fg = "#007eb8"
  },
  NeotestTest = {
    fg = "#777777"
  },
  NeotestWinSelect = {
    fg = "#007eb8"
  },
  NoiceCmdlineIconInput = {
    fg = "#a38a11"
  },
  NoiceCmdlineIconLua = {
    fg = "#0099b6"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#a38a11"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#0099b6"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#a38a11"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#0099b6"
  },
  NoiceCompletionItemKindArray = "LspKindArray",
  NoiceCompletionItemKindBoolean = "LspKindBoolean",
  NoiceCompletionItemKindClass = "LspKindClass",
  NoiceCompletionItemKindColor = "LspKindColor",
  NoiceCompletionItemKindConstant = "LspKindConstant",
  NoiceCompletionItemKindConstructor = "LspKindConstructor",
  NoiceCompletionItemKindDefault = {
    bg = "NONE",
    fg = "#777777"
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
  NoiceFormatLevelError = {
    bg = "#0e0202",
    fg = "#901616"
  },
  NoiceFormatLevelInfo = {
    bg = "#000e0d",
    fg = "#008682"
  },
  NoiceFormatLevelWarn = {
    bg = "#100e02",
    fg = "#a38a11"
  },
  NonText = {
    fg = "#323232"
  },
  Normal = {
    bg = "#000000",
    fg = "#828282"
  },
  NormalFloat = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  NormalNC = {
    bg = "#000000",
    fg = "#828282"
  },
  NormalSB = {
    bg = "#0c0c0c",
    fg = "#777777"
  },
  NotifyBackground = {
    bg = "#000000",
    fg = "#828282"
  },
  NotifyDEBUGBody = {
    bg = "#000000",
    fg = "#828282"
  },
  NotifyDEBUGBorder = {
    bg = "#000000",
    fg = "#191919"
  },
  NotifyDEBUGIcon = {
    fg = "#5c5c5c"
  },
  NotifyDEBUGTitle = {
    fg = "#5c5c5c"
  },
  NotifyERRORBody = {
    bg = "#000000",
    fg = "#828282"
  },
  NotifyERRORBorder = {
    bg = "#000000",
    fg = "#3e0404"
  },
  NotifyERRORIcon = {
    fg = "#901616"
  },
  NotifyERRORTitle = {
    fg = "#901616"
  },
  NotifyINFOBody = {
    bg = "#000000",
    fg = "#828282"
  },
  NotifyINFOBorder = {
    bg = "#000000",
    fg = "#002d2b"
  },
  NotifyINFOIcon = {
    fg = "#008682"
  },
  NotifyINFOTitle = {
    fg = "#008682"
  },
  NotifyTRACEBody = {
    bg = "#000000",
    fg = "#828282"
  },
  NotifyTRACEBorder = {
    bg = "#000000",
    fg = "#281431"
  },
  NotifyTRACEIcon = {
    fg = "#8543a3"
  },
  NotifyTRACETitle = {
    fg = "#8543a3"
  },
  NotifyWARNBody = {
    bg = "#000000",
    fg = "#828282"
  },
  NotifyWARNBorder = {
    bg = "#000000",
    fg = "#3e3300"
  },
  NotifyWARNIcon = {
    fg = "#a38a11"
  },
  NotifyWARNTitle = {
    fg = "#a38a11"
  },
  Number = {
    fg = "#b86200",
    italic = true
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#007eb8"
  },
  NvimTreeGitDeleted = {
    fg = "#b81f1f"
  },
  NvimTreeGitDirty = {
    fg = "#2c5988"
  },
  NvimTreeGitNew = {
    fg = "#4a805c"
  },
  NvimTreeImageFile = {
    fg = "#777777"
  },
  NvimTreeIndentMarker = {
    fg = "#272727"
  },
  NvimTreeNormal = {
    bg = "#0c0c0c",
    fg = "#777777"
  },
  NvimTreeNormalNC = {
    bg = "#0c0c0c",
    fg = "#777777"
  },
  NvimTreeOpenedFile = {
    bg = "#1c1c1c"
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#005f8c"
  },
  NvimTreeSpecialFile = {
    fg = "#8543a3",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#007eb8"
  },
  NvimTreeWinSeparator = {
    bg = "#0c0c0c",
    fg = "#0c0c0c"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#0099b6"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#b86200"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#8543a3"
  },
  OctoStateChangesRequested = {
    bg = "#100e02",
    fg = "#a38a11"
  },
  OctoStateClosed = {
    bg = "#0e0202",
    fg = "#901616"
  },
  OctoStateMerged = {
    bg = "#110915",
    fg = "#954cb8"
  },
  OctoStateOpen = {
    bg = "#000e0d",
    fg = "#008682"
  },
  OctoStatePending = {
    bg = "#100e02",
    fg = "#a38a11"
  },
  OctoStatusColumn = {
    fg = "#0099b6"
  },
  Operator = {
    fg = "#22a9a9"
  },
  Pmenu = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  PmenuMatch = {
    bg = "#0c0c0c",
    fg = "#0099b6"
  },
  PmenuMatchSel = {
    bg = "#2b2b2b",
    fg = "#0099b6"
  },
  PmenuSbar = {
    bg = "#111111"
  },
  PmenuSel = {
    bg = "#2b2b2b"
  },
  PmenuThumb = {
    bg = "#272727"
  },
  PreProc = {
    fg = "#00b4b4"
  },
  Question = {
    fg = "#007eb8"
  },
  QuickFixLine = {
    bg = "#0f0000",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#007eb8"
  },
  RainbowDelimiterCyan = {
    fg = "#00b4b4"
  },
  RainbowDelimiterGreen = {
    fg = "#2f8236"
  },
  RainbowDelimiterOrange = {
    fg = "#b86200"
  },
  RainbowDelimiterRed = {
    fg = "#901616"
  },
  RainbowDelimiterViolet = {
    fg = "#8543a3"
  },
  RainbowDelimiterYellow = {
    fg = "#a38a11"
  },
  ReferencesCount = {
    fg = "#8543a3"
  },
  ReferencesIcon = {
    fg = "#007eb8"
  },
  RenderMarkdownBullet = {
    fg = "#b86200"
  },
  RenderMarkdownCode = {
    bg = "#0c0c0c"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#b86200"
  },
  RenderMarkdownH1Bg = {
    bg = "#000e15"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#005f8c"
  },
  RenderMarkdownH2Bg = {
    bg = "#151100"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#85700e"
  },
  RenderMarkdownH3Bg = {
    bg = "#061107"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#2f8236"
  },
  RenderMarkdownH4Bg = {
    bg = "#000f0e"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#008682"
  },
  RenderMarkdownH5Bg = {
    bg = "#110915"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#954cb8"
  },
  RenderMarkdownH6Bg = {
    bg = "#0e0610"
  },
  RenderMarkdownH6Fg = {
    bold = true,
    fg = "#8543a3"
  },
  RenderMarkdownH7Bg = {
    bg = "#150b00"
  },
  RenderMarkdownH7Fg = {
    bold = true,
    fg = "#b86200"
  },
  RenderMarkdownH8Bg = {
    bg = "#150303"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#901616"
  },
  RenderMarkdownTableHead = {
    fg = "#901616"
  },
  RenderMarkdownTableRow = {
    fg = "#b86200"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#901616"
  },
  ScrollbarErrorHandle = {
    bg = "#1c1c1c",
    fg = "#901616"
  },
  ScrollbarHandle = {
    bg = "#1c1c1c",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#008682"
  },
  ScrollbarHintHandle = {
    bg = "#1c1c1c",
    fg = "#008682"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#008682"
  },
  ScrollbarInfoHandle = {
    bg = "#1c1c1c",
    fg = "#008682"
  },
  ScrollbarMisc = {
    bg = "NONE",
    fg = "#8543a3"
  },
  ScrollbarMiscHandle = {
    bg = "#1c1c1c",
    fg = "#8543a3"
  },
  ScrollbarSearch = {
    bg = "NONE",
    fg = "#b86200"
  },
  ScrollbarSearchHandle = {
    bg = "#1c1c1c",
    fg = "#b86200"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#a38a11"
  },
  ScrollbarWarnHandle = {
    bg = "#1c1c1c",
    fg = "#a38a11"
  },
  Search = {
    bg = "#04081b"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#4a805c"
  },
  SidekickSignChange = {
    fg = "#2c5988"
  },
  SidekickSignDelete = {
    fg = "#b81f1f"
  },
  SignColumn = {
    bg = "#000000",
    fg = "#272727"
  },
  SignColumnSB = {
    bg = "#0c0c0c",
    fg = "#272727"
  },
  SnacksDashboardDesc = {
    fg = "#00b4b4"
  },
  SnacksDashboardDir = {
    fg = "#323232"
  },
  SnacksDashboardFooter = {
    fg = "#0099b6"
  },
  SnacksDashboardHeader = {
    fg = "#007eb8"
  },
  SnacksDashboardIcon = {
    fg = "#0099b6"
  },
  SnacksDashboardKey = {
    fg = "#b86200"
  },
  SnacksDashboardSpecial = {
    fg = "#8543a3"
  },
  SnacksDiffConflict = {
    bg = "#100e02",
    fg = "#a38a11"
  },
  SnacksDiffConflictLineNr = {
    bg = "#100e02",
    fg = "#a38a11"
  },
  SnacksDiffHeader = {
    bg = "#000e0d",
    fg = "#008682"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#0099b6"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#001114",
    fg = "#0099b6"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#0099b6"
  },
  SnacksIndent = {
    fg = "#060606",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#007eb8",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#a38a11",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#2f8236",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#008682",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#954cb8",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#8543a3",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#b86200",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#901616",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#252525",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#a38a11"
  },
  SnacksInputIcon = {
    fg = "#0099b6"
  },
  SnacksInputTitle = {
    fg = "#a38a11"
  },
  SnacksNotifierBorderDebug = {
    bg = "#000000",
    fg = "#212121"
  },
  SnacksNotifierBorderError = {
    bg = "#000000",
    fg = "#520505"
  },
  SnacksNotifierBorderInfo = {
    bg = "#000000",
    fg = "#003b3a"
  },
  SnacksNotifierBorderTrace = {
    bg = "#000000",
    fg = "#351b42"
  },
  SnacksNotifierBorderWarn = {
    bg = "#000000",
    fg = "#524400"
  },
  SnacksNotifierDebug = {
    bg = "#000000",
    fg = "#828282"
  },
  SnacksNotifierError = {
    bg = "#000000",
    fg = "#828282"
  },
  SnacksNotifierIconDebug = {
    fg = "#5c5c5c"
  },
  SnacksNotifierIconError = {
    fg = "#901616"
  },
  SnacksNotifierIconInfo = {
    fg = "#008682"
  },
  SnacksNotifierIconTrace = {
    fg = "#8543a3"
  },
  SnacksNotifierIconWarn = {
    fg = "#a38a11"
  },
  SnacksNotifierInfo = {
    bg = "#000000",
    fg = "#828282"
  },
  SnacksNotifierTitleDebug = {
    fg = "#5c5c5c"
  },
  SnacksNotifierTitleError = {
    fg = "#901616"
  },
  SnacksNotifierTitleInfo = {
    fg = "#008682"
  },
  SnacksNotifierTitleTrace = {
    fg = "#8543a3"
  },
  SnacksNotifierTitleWarn = {
    fg = "#a38a11"
  },
  SnacksNotifierTrace = {
    bg = "#000000",
    fg = "#828282"
  },
  SnacksNotifierWarn = {
    bg = "#000000",
    fg = "#828282"
  },
  SnacksPickerBoxTitle = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  SnacksPickerInputBorder = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  SnacksPickerInputTitle = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  SnacksPickerPickWin = {
    bg = "#00628f",
    bold = true,
    fg = "#6b6b6b"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#99365c",
    bold = true,
    fg = "#6b6b6b"
  },
  SnacksPickerSelected = {
    fg = "#99365c"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#001114",
    fg = "#0099b6"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#000507",
    fg = "#323232"
  },
  SnacksProfilerIconInfo = {
    bg = "#00333d",
    fg = "#0099b6"
  },
  SnacksProfilerIconTrace = {
    bg = "#000e16",
    fg = "#323232"
  },
  SnacksZenIcon = {
    fg = "#8543a3"
  },
  Sneak = {
    bg = "#954cb8",
    fg = "#1c1c1c"
  },
  SneakScope = {
    bg = "#0f0000"
  },
  Special = {
    fg = "#0099b6"
  },
  SpecialKey = {
    fg = "#323232"
  },
  SpellBad = {
    sp = "#901616",
    undercurl = true
  },
  SpellCap = {
    sp = "#a38a11",
    undercurl = true
  },
  SpellLocal = {
    sp = "#008682",
    undercurl = true
  },
  SpellRare = {
    sp = "#008682",
    undercurl = true
  },
  Statement = {
    fg = "#954cb8"
  },
  StatusLine = {
    bg = "#0c0c0c",
    fg = "#777777"
  },
  StatusLineNC = {
    bg = "#0c0c0c",
    fg = "#272727"
  },
  String = {
    fg = "#2f8236"
  },
  Substitute = {
    bg = "#901616",
    fg = "#000000"
  },
  SupermavenSuggestion = {
    fg = "#2c2c2c"
  },
  TabLine = {
    bg = "#0c0c0c",
    fg = "#272727"
  },
  TabLineFill = {
    bg = "#000000"
  },
  TabLineSel = {
    bg = "#030405",
    fg = "#828282"
  },
  TargetWord = {
    fg = "#00b4b4"
  },
  TelescopeBorder = {
    bg = "#0c0c0c",
    fg = "#0088a2"
  },
  TelescopeNormal = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  TelescopePromptBorder = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  TelescopePromptTitle = {
    bg = "#0c0c0c",
    fg = "#b86200"
  },
  TelescopeResultsComment = {
    fg = "#323232"
  },
  Title = {
    bold = true,
    fg = "#005f8c"
  },
  Todo = {
    bg = "#a38a11",
    fg = "#000000"
  },
  TreesitterContext = {
    bg = "#030405"
  },
  TreesitterContextLineNumber = {
    bg = "#030405",
    fg = "#272727"
  },
  TroubleCount = {
    bg = "#272727",
    fg = "#954cb8"
  },
  TroubleNormal = {
    bg = "#0c0c0c",
    fg = "#828282"
  },
  TroubleText = {
    fg = "#777777"
  },
  Type = {
    fg = "#a38a11"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#272727"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#a38a11"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#005f8c"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#85700e"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#2f8236"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#008682"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#954cb8"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#8543a3"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#b86200"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#901616"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#a38a11"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#007eb8"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#b86200"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#007eb8"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#2f8236"
  },
  Visual = {
    bg = "#0f0000"
  },
  VisualNOS = {
    bg = "#0f0000"
  },
  WarningMsg = {
    fg = "#a38a11"
  },
  WhichKey = {
    fg = "#00b4b4"
  },
  WhichKeyDesc = {
    fg = "#954cb8"
  },
  WhichKeyGroup = {
    fg = "#007eb8"
  },
  WhichKeyNormal = {
    bg = "#0c0c0c"
  },
  WhichKeySeparator = {
    fg = "#5c5c5c"
  },
  WhichKeyValue = {
    fg = "#464646"
  },
  Whitespace = {
    fg = "#272727"
  },
  WildMenu = {
    bg = "#0f0000"
  },
  WinBar = {
    bg = "#030405",
    fg = "#686868"
  },
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#272727"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#000f0e",
    fg = "#008682"
  },
  debugPC = {
    bg = "#0c0c0c"
  },
  diffAdded = {
    bg = "#00201e",
    fg = "#4a805c"
  },
  diffChanged = {
    bg = "#00070a",
    fg = "#2c5988"
  },
  diffFile = {
    fg = "#007eb8"
  },
  diffIndexLine = {
    fg = "#954cb8"
  },
  diffLine = {
    fg = "#5c5c5c"
  },
  diffNewFile = {
    bg = "#00201e",
    fg = "#0099b6"
  },
  diffOldFile = {
    bg = "#330303",
    fg = "#0099b6"
  },
  diffRemoved = {
    bg = "#330303",
    fg = "#b81f1f"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#901616"
  },
  healthSuccess = {
    fg = "#269592"
  },
  healthWarning = {
    fg = "#a38a11"
  },
  helpCommand = {
    bg = "#2c2c2c",
    fg = "#007eb8"
  },
  helpExample = {
    fg = "#5c5c5c"
  },
  htmlH1 = {
    bold = true,
    fg = "#954cb8"
  },
  htmlH2 = {
    bold = true,
    fg = "#005f8c"
  },
  illuminatedCurWord = {
    bg = "#040608"
  },
  illuminatedWord = {
    bg = "#040608"
  },
  lCursor = {
    bg = "#828282",
    fg = "#000000"
  },
  qfFileName = {
    fg = "#007eb8"
  },
  qfLineNr = {
    fg = "#464646"
  }
}
