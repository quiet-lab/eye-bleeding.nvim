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
  blue = "#009de6",
  blue0 = "#007ab3",
  blue1 = "#00bfe4",
  blue2 = "#00a7a2",
  blue5 = "#2ad3d3",
  blue6 = "#79d0d0",
  blue7 = "#003d59",
  border = "#313131",
  border_highlight = "#00aaca",
  comment = "#5c5c5c",
  cyan = "#00e1e1",
  dark3 = "#3e3e3e",
  dark5 = "#585858",
  diff = {
    add = "#002826",
    change = "#00090d",
    delete = "#400404",
    text = "#003d59"
  },
  error = "#b41b1b",
  fg = "#a2a2a2",
  fg_dark = "#959595",
  fg_float = "#a2a2a2",
  fg_gutter = "#313131",
  fg_sidebar = "#959595",
  git = {
    add = "#5ca073",
    change = "#376faa",
    delete = "#e62727",
    ignore = "#3e3e3e"
  },
  green = "#3ba243",
  green1 = "#2fbab6",
  green2 = "#009e99",
  hint = "#00a7a2",
  info = "#00a7a2",
  magenta = "#ba5fe6",
  magenta2 = "#bf4373",
  none = "NONE",
  orange = "#e67a00",
  purple = "#a654cc",
  rainbow = { "#009de6", "#ccad15", "#3ba243", "#00a7a2", "#ba5fe6", "#a654cc", "#e67a00", "#b41b1b" },
  red = "#b41b1b",
  red1 = "#b41b1b",
  teal = "#00a7a2",
  terminal = {
    black = "#000000",
    black_bright = "#373737",
    blue = "#009de6",
    blue_bright = "#5fbaff",
    cyan = "#00e1e1",
    cyan_bright = "#a3ffff",
    green = "#3ba243",
    green_bright = "#00e82d",
    magenta = "#ba5fe6",
    magenta_bright = "#d481ff",
    red = "#b41b1b",
    red_bright = "#ff5555",
    white = "#959595",
    white_bright = "#a2a2a2",
    yellow = "#ccad15",
    yellow_bright = "#ffe49e"
  },
  terminal_black = "#373737",
  todo = "#009de6",
  warning = "#ccad15",
  yellow = "#ccad15"
}

local highlights = {
  ["@annotation"] = "PreProc",
  ["@attribute"] = {
    fg = "#6ca117"
  },
  ["@attribute.builtin"] = {
    bold = true
  },
  ["@boolean"] = {
    bold = true,
    fg = "#e67a00"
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
    fg = "#b41b1b"
  },
  ["@comment.hint"] = {
    fg = "#00a7a2"
  },
  ["@comment.info"] = {
    fg = "#00a7a2"
  },
  ["@comment.luadoc"] = "@comment",
  ["@comment.note"] = {
    bold = true,
    fg = "#868686"
  },
  ["@comment.todo"] = {
    bold = true,
    fg = "#00a7a2"
  },
  ["@comment.warning"] = {
    bold = true,
    fg = "#d16100"
  },
  ["@constant"] = {
    fg = "#e67a00"
  },
  ["@constant.builtin"] = {
    bold = true,
    fg = "#3ba243"
  },
  ["@constant.builtin.luadoc"] = "@comment",
  ["@constant.comment"] = "@comment",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#ccad15",
    italic = true,
    nocombine = true
  },
  ["@constructor.lua"] = {
    fg = "#ba5fe6"
  },
  ["@constructor.tsx"] = {
    fg = "#00bfe4"
  },
  ["@diff.delta"] = "DiffChange",
  ["@diff.minus"] = "DiffDelete",
  ["@diff.plus"] = "DiffAdd",
  ["@function"] = {
    fg = "#3ba243",
    nocombine = true
  },
  ["@function.builtin"] = {
    bold = true,
    fg = "#3ba243"
  },
  ["@function.builtin.dunder"] = {
    bold = true,
    fg = "#3ba243",
    nocombine = true
  },
  ["@function.builtin.dunder.call"] = {
    bold = true,
    fg = "#3ba243",
    italic = true,
    nocombine = true
  },
  ["@function.call"] = {
    fg = "#3ba243",
    italic = true,
    nocombine = true
  },
  ["@function.jsdoc"] = "@comment",
  ["@function.macro"] = {
    fg = "#b41b1b",
    nocombine = true
  },
  ["@function.macro.builtin"] = {
    bold = true,
    fg = "#b41b1b",
    nocombine = true
  },
  ["@function.macro.luadoc"] = "@comment",
  ["@function.method"] = {
    fg = "#3ba243",
    nocombine = true
  },
  ["@function.method.call"] = {
    fg = "#3ba243",
    italic = true,
    nocombine = true
  },
  ["@keyword"] = {
    bold = true
  },
  ["@keyword.conditional"] = {
    bold = true,
    fg = "#00e1e1"
  },
  ["@keyword.coroutine"] = {
    bold = true,
    fg = "#91a720"
  },
  ["@keyword.coroutine.luadoc"] = "@comment",
  ["@keyword.debug"] = {
    bold = true,
    fg = "#e67a00"
  },
  ["@keyword.directive"] = {
    bold = true,
    fg = "#00e1e1"
  },
  ["@keyword.directive.define"] = {
    bold = true,
    fg = "#00e1e1"
  },
  ["@keyword.exception"] = {
    bold = true,
    fg = "#b41b1b"
  },
  ["@keyword.function"] = {
    bold = true,
    fg = "#3ba243"
  },
  ["@keyword.function.luadoc"] = "@comment",
  ["@keyword.import"] = {
    bold = true,
    fg = "#5ca073"
  },
  ["@keyword.import.luadoc"] = "@comment",
  ["@keyword.jsdoc"] = "@comment",
  ["@keyword.luadoc"] = "@comment",
  ["@keyword.modifier.luadoc"] = "@comment",
  ["@keyword.operator"] = {
    bold = true,
    fg = "#ba5fe6"
  },
  ["@keyword.repeat"] = {
    bold = true,
    fg = "#ba5fe6"
  },
  ["@keyword.return"] = {
    bold = true,
    fg = "#b11989"
  },
  ["@keyword.return.luadoc"] = "@comment",
  ["@keyword.storage"] = {
    bold = true,
    fg = "#a68c11"
  },
  ["@keyword.type"] = {
    bold = true,
    fg = "#a68c11"
  },
  ["@label"] = {
    fg = "#009de6"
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
    sp = "#b41b1b",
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
    fg = "#0077af"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#1a1500",
    bold = true,
    fg = "#a68c11"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#081509",
    bold = true,
    fg = "#3ba243"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#001312",
    bold = true,
    fg = "#00a7a2"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#150b1a",
    bold = true,
    fg = "#ba5fe6"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#110814",
    bold = true,
    fg = "#a654cc"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#1a0e00",
    bold = true,
    fg = "#e67a00"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#1a0404",
    bold = true,
    fg = "#b41b1b"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#00a7a2"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#2ad3d3"
  },
  ["@markup.list.checked"] = {
    fg = "#2fbab6"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#e67a00"
  },
  ["@markup.list.unchecked"] = {
    fg = "#009de6"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#373737",
    fg = "#009de6"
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
    fg = "#a2a2a2",
    nocombine = true
  },
  ["@module.builtin"] = {
    bold = true,
    fg = "#868686",
    nocombine = true
  },
  ["@module.luadoc"] = "@comment",
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {
    fg = "#a2a2a2",
    nocombine = true
  },
  ["@number"] = "Number",
  ["@number.comment"] = "@comment",
  ["@number.float"] = "Float",
  ["@number.luadoc"] = "@comment",
  ["@operator"] = {
    fg = "#2ad3d3"
  },
  ["@operator.luadoc"] = "@comment",
  ["@property"] = {
    fg = "#a2a2a2",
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
    fg = "#2ad3d3"
  },
  ["@punctuation.delimiter.comment"] = "@comment",
  ["@punctuation.delimiter.jsdoc"] = "@comment",
  ["@punctuation.delimiter.luadoc"] = "@comment",
  ["@punctuation.special"] = {
    fg = "#2ad3d3"
  },
  ["@punctuation.special.luadoc"] = "@comment",
  ["@punctuation.special.markdown"] = {
    fg = "#e67a00"
  },
  ["@string"] = {
    fg = "#009de6",
    italic = true
  },
  ["@string.documentation"] = {
    fg = "#5f894a",
    italic = true
  },
  ["@string.escape"] = {
    fg = "#ba5fe6"
  },
  ["@string.luadoc"] = "@comment",
  ["@string.regexp"] = {
    fg = "#e6508a"
  },
  ["@string.special.path.luadoc"] = "@comment",
  ["@string.special.url.comment"] = "@comment",
  ["@tag"] = "Label",
  ["@tag.attribute"] = {
    fg = "#2fbab6"
  },
  ["@tag.builtin"] = {
    bold = true,
    fg = "#00bfe4"
  },
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#007ab3"
  },
  ["@tag.javascript"] = {
    fg = "#b41b1b",
    nocombine = true
  },
  ["@tag.tsx"] = {
    fg = "#b41b1b",
    nocombine = true
  },
  ["@type"] = {
    fg = "#ccad15",
    nocombine = true
  },
  ["@type.builtin"] = {
    bold = true,
    fg = "#a68c11",
    nocombine = true
  },
  ["@type.builtin.luadoc"] = "@comment",
  ["@type.definition"] = {
    fg = "#ccad15",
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
    fg = "#868686",
    nocombine = true
  },
  ["@variable.builtin.dunder.invalid"] = {
    fg = "#b41b1b",
    nocombine = true,
    strikethrough = true
  },
  ["@variable.builtin.luadoc"] = "@comment",
  ["@variable.jsdoc"] = "@comment",
  ["@variable.luadoc"] = "@comment",
  ["@variable.member"] = {
    fg = "#a2a2a2",
    nocombine = true
  },
  ["@variable.member.luadoc"] = "@comment",
  ["@variable.parameter"] = {
    fg = "#a2a2a2",
    nocombine = true
  },
  ["@variable.parameter.builtin"] = {
    bold = true,
    fg = "#868686",
    nocombine = true
  },
  ["@variable.parameter.jsdoc"] = "@comment",
  ["@variable.parameter.luadoc"] = "@comment",
  ALEErrorSign = {
    fg = "#b41b1b"
  },
  ALEWarningSign = {
    fg = "#ccad15"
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
    fg = "#313131"
  },
  AerialInterfaceIcon = "LspKindInterface",
  AerialKeyIcon = "LspKindKey",
  AerialKeywordIcon = "LspKindKeyword",
  AerialLine = {
    bg = "#000608",
    fg = "#3e3e3e"
  },
  AerialMethodIcon = "LspKindMethod",
  AerialModuleIcon = "LspKindModule",
  AerialNamespaceIcon = "LspKindNamespace",
  AerialNormal = {
    bg = "NONE",
    fg = "#a2a2a2"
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
    fg = "#00e1e1"
  },
  AlphaFooter = {
    fg = "#00bfe4"
  },
  AlphaHeader = {
    fg = "#009de6"
  },
  AlphaHeaderLabel = {
    fg = "#e67a00"
  },
  AlphaShortcut = {
    fg = "#e67a00"
  },
  BlinkCmpDoc = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  BlinkCmpDocBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  BlinkCmpGhostText = {
    fg = "#373737"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#00a7a2"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#00a7a2"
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
    fg = "#00a7a2"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#00a7a2"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#a2a2a2"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#313131",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#00bfe4"
  },
  BlinkCmpMenu = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  BlinkCmpMenuBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  BlinkCmpSignatureHelp = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  Bold = {
    bold = true,
    fg = "#868686"
  },
  BufferAlternate = {
    bg = "#313131",
    fg = "#a2a2a2"
  },
  BufferAlternateADDED = {
    bg = "#313131",
    fg = "#5ca073"
  },
  BufferAlternateCHANGED = {
    bg = "#313131",
    fg = "#376faa"
  },
  BufferAlternateDELETED = {
    bg = "#313131",
    fg = "#e62727"
  },
  BufferAlternateERROR = {
    bg = "#313131",
    fg = "#b41b1b"
  },
  BufferAlternateHINT = {
    bg = "#313131",
    fg = "#00a7a2"
  },
  BufferAlternateINFO = {
    bg = "#313131",
    fg = "#00a7a2"
  },
  BufferAlternateIndex = {
    bg = "#313131",
    fg = "#00a7a2"
  },
  BufferAlternateMod = {
    bg = "#313131",
    fg = "#ccad15"
  },
  BufferAlternateSign = {
    bg = "#313131",
    fg = "#00a7a2"
  },
  BufferAlternateTarget = {
    bg = "#313131",
    fg = "#b41b1b"
  },
  BufferAlternateWARN = {
    bg = "#313131",
    fg = "#ccad15"
  },
  BufferCurrent = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  BufferCurrentADDED = {
    bg = "#000000",
    fg = "#5ca073"
  },
  BufferCurrentCHANGED = {
    bg = "#000000",
    fg = "#376faa"
  },
  BufferCurrentDELETED = {
    bg = "#000000",
    fg = "#e62727"
  },
  BufferCurrentERROR = {
    bg = "#000000",
    fg = "#b41b1b"
  },
  BufferCurrentHINT = {
    bg = "#000000",
    fg = "#00a7a2"
  },
  BufferCurrentINFO = {
    bg = "#000000",
    fg = "#00a7a2"
  },
  BufferCurrentIndex = {
    bg = "#000000",
    fg = "#00a7a2"
  },
  BufferCurrentMod = {
    bg = "#000000",
    fg = "#ccad15"
  },
  BufferCurrentSign = {
    bg = "#000000",
    fg = "#000000"
  },
  BufferCurrentTarget = {
    bg = "#000000",
    fg = "#b41b1b"
  },
  BufferCurrentWARN = {
    bg = "#000000",
    fg = "#ccad15"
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
    fg = "#585858"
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
    fg = "#b41b1b"
  },
  BufferInactiveWARN = {
    bg = "#0b0b0b",
    fg = "#ccaa00"
  },
  BufferLineIndicatorSelected = {
    fg = "#376faa"
  },
  BufferOffset = {
    bg = "#0c0c0c",
    fg = "#585858"
  },
  BufferTabpageFill = {
    bg = "#161616",
    fg = "#585858"
  },
  BufferTabpages = {
    bg = "#0c0c0c",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  BufferVisibleADDED = {
    bg = "#0c0c0c",
    fg = "#5ca073"
  },
  BufferVisibleCHANGED = {
    bg = "#0c0c0c",
    fg = "#376faa"
  },
  BufferVisibleDELETED = {
    bg = "#0c0c0c",
    fg = "#e62727"
  },
  BufferVisibleERROR = {
    bg = "#0c0c0c",
    fg = "#b41b1b"
  },
  BufferVisibleHINT = {
    bg = "#0c0c0c",
    fg = "#00a7a2"
  },
  BufferVisibleINFO = {
    bg = "#0c0c0c",
    fg = "#00a7a2"
  },
  BufferVisibleIndex = {
    bg = "#0c0c0c",
    fg = "#00a7a2"
  },
  BufferVisibleMod = {
    bg = "#0c0c0c",
    fg = "#ccad15"
  },
  BufferVisibleSign = {
    bg = "#0c0c0c",
    fg = "#00a7a2"
  },
  BufferVisibleTarget = {
    bg = "#0c0c0c",
    fg = "#b41b1b"
  },
  BufferVisibleWARN = {
    bg = "#0c0c0c",
    fg = "#ccad15"
  },
  Character = {
    fg = "#3ba243"
  },
  CmpDocumentation = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  CmpDocumentationBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  CmpGhostText = {
    fg = "#373737"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#a2a2a2"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#313131",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#00bfe4"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#00bfe4"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindCodeium = {
    bg = "NONE",
    fg = "#00a7a2"
  },
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindCopilot = {
    bg = "NONE",
    fg = "#00a7a2"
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
    fg = "#00a7a2"
  },
  CmpItemKindTabNine = {
    bg = "NONE",
    fg = "#00a7a2"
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
    fg = "#373737"
  },
  ColorColumn = {
    bg = "#1c1c1c"
  },
  Comment = {
    fg = "#5c5c5c",
    italic = true
  },
  ComplHint = {
    fg = "#373737"
  },
  Conceal = {
    fg = "#585858"
  },
  Constant = {
    fg = "#e67a00"
  },
  CopilotAnnotation = {
    fg = "#373737"
  },
  CopilotSuggestion = {
    fg = "#373737"
  },
  CurSearch = {
    bg = "#020d0a"
  },
  Cursor = {
    bg = "#a2a2a2",
    fg = "#000000"
  },
  CursorColumn = {
    bg = "#1c1c1c"
  },
  CursorIM = {
    bg = "#a2a2a2",
    fg = "#000000"
  },
  CursorLine = {
    bg = "#030405"
  },
  CursorLineNr = {
    bold = true,
    fg = "#e67a00"
  },
  DapStoppedLine = {
    bg = "#1a1500"
  },
  DashboardDesc = {
    fg = "#00e1e1"
  },
  DashboardFiles = {
    fg = "#009de6"
  },
  DashboardFooter = {
    fg = "#00bfe4"
  },
  DashboardHeader = {
    fg = "#009de6"
  },
  DashboardIcon = {
    fg = "#00e1e1"
  },
  DashboardKey = {
    fg = "#e67a00"
  },
  DashboardMruIcon = {
    fg = "#a654cc"
  },
  DashboardMruTitle = {
    fg = "#00e1e1"
  },
  DashboardProjectIcon = {
    fg = "#ccad15"
  },
  DashboardProjectTitle = {
    fg = "#00e1e1"
  },
  DashboardProjectTitleIcon = {
    fg = "#e67a00"
  },
  DashboardShortCut = {
    fg = "#00e1e1"
  },
  DashboardShortCutIcon = {
    fg = "#ba5fe6"
  },
  Debug = {
    fg = "#e67a00"
  },
  DefinitionCount = {
    fg = "#a654cc"
  },
  DefinitionIcon = {
    fg = "#009de6"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#b41b1b"
  },
  DiagnosticHint = {
    fg = "#00a7a2"
  },
  DiagnosticInfo = {
    fg = "#00a7a2"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#b41b1b",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#00a7a2",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#00a7a2",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#ccad15",
    undercurl = true
  },
  DiagnosticUnnecessary = {
    fg = "#373737"
  },
  DiagnosticVirtualTextError = {
    fg = "#b41b1b",
    italic = true,
    underdotted = true
  },
  DiagnosticVirtualTextHint = {
    fg = "#00a7a2",
    italic = true,
    underdotted = true
  },
  DiagnosticVirtualTextInfo = {
    fg = "#00a7a2",
    italic = true,
    underdotted = true
  },
  DiagnosticVirtualTextWarn = {
    fg = "#ccad15",
    italic = true,
    underdotted = true
  },
  DiagnosticWarn = {
    fg = "#ccad15"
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
    fg = "#009de6"
  },
  EndOfBuffer = {
    fg = "#000000"
  },
  Error = {
    fg = "#b41b1b"
  },
  ErrorMsg = {
    fg = "#b41b1b"
  },
  FlashBackdrop = {
    fg = "#3e3e3e"
  },
  FlashLabel = {
    bg = "#bf4373",
    bold = true,
    fg = "#868686"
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
    fg = "#5c5c5c"
  },
  Folded = {
    bg = "#313131",
    fg = "#009de6"
  },
  Foo = {
    bg = "#bf4373",
    fg = "#a2a2a2"
  },
  Function = {
    fg = "#009de6"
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
    fg = "#a2a2a2"
  },
  FzfLuaFzfPointer = {
    fg = "#bf4373"
  },
  FzfLuaFzfSeparator = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  FzfLuaTitle = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  GitGutterAdd = {
    fg = "#5ca073"
  },
  GitGutterAddLineNr = {
    fg = "#5ca073"
  },
  GitGutterChange = {
    fg = "#376faa"
  },
  GitGutterChangeLineNr = {
    fg = "#376faa"
  },
  GitGutterDelete = {
    fg = "#e62727"
  },
  GitGutterDeleteLineNr = {
    fg = "#e62727"
  },
  GitSignsAdd = {
    fg = "#5ca073"
  },
  GitSignsChange = {
    fg = "#376faa"
  },
  GitSignsDelete = {
    fg = "#e62727"
  },
  GlyphPalette1 = {
    fg = "#b41b1b"
  },
  GlyphPalette2 = {
    fg = "#3ba243"
  },
  GlyphPalette3 = {
    fg = "#ccad15"
  },
  GlyphPalette4 = {
    fg = "#009de6"
  },
  GlyphPalette6 = {
    fg = "#2fbab6"
  },
  GlyphPalette7 = {
    fg = "#a2a2a2"
  },
  GlyphPalette9 = {
    fg = "#b41b1b"
  },
  GrugFarHelpHeader = {
    fg = "#5c5c5c"
  },
  GrugFarHelpHeaderKey = {
    fg = "#00e1e1"
  },
  GrugFarInputLabel = {
    fg = "#00bfe4"
  },
  GrugFarInputPlaceholder = {
    fg = "#3e3e3e"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#376faa"
  },
  GrugFarResultsHeader = {
    fg = "#e67a00"
  },
  GrugFarResultsLineColumn = {
    fg = "#3e3e3e"
  },
  GrugFarResultsLineNo = {
    fg = "#3e3e3e"
  },
  GrugFarResultsMatch = {
    bg = "#b41b1b",
    fg = "#000000"
  },
  GrugFarResultsStats = {
    fg = "#009de6"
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
    fg = "#00a7a2"
  },
  HopNextKey2 = {
    fg = "#00706c"
  },
  HopUnmatched = {
    fg = "#3e3e3e"
  },
  IblIndent = {
    fg = "#070707",
    nocombine = true
  },
  IblScope = {
    fg = "#2e2e2e",
    nocombine = true
  },
  Identifier = {
    fg = "#ba5fe6"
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
    bg = "#a77c52",
    fg = "#000000"
  },
  IndentBlanklineChar = {
    fg = "#070707",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#2e2e2e",
    nocombine = true
  },
  IndentLine = {
    fg = "#070707",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#2e2e2e",
    nocombine = true
  },
  Italic = {
    fg = "#a2a2a2",
    italic = true
  },
  Keyword = {
    fg = "#00e1e1"
  },
  LazyProgressDone = {
    bold = true,
    fg = "#bf4373"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#313131"
  },
  LeapBackdrop = {
    fg = "#3e3e3e"
  },
  LeapLabel = {
    bold = true,
    fg = "#bf4373"
  },
  LeapMatch = {
    bg = "#bf4373",
    bold = true,
    fg = "#868686"
  },
  LineNr = {
    fg = "#313131"
  },
  LineNrAbove = {
    fg = "#313131"
  },
  LineNrBelow = {
    fg = "#313131"
  },
  LspCodeLens = {
    fg = "#5c5c5c"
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
    fg = "#3e3e3e",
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
    fg = "#00e1e1"
  },
  LspSagaCodeActionBorder = {
    fg = "#009de6"
  },
  LspSagaCodeActionContent = {
    fg = "#a654cc"
  },
  LspSagaCodeActionTitle = {
    fg = "#00bfe4"
  },
  LspSagaDefPreviewBorder = {
    fg = "#3ba243"
  },
  LspSagaFinderSelection = {
    fg = "#003d5a"
  },
  LspSagaHoverBorder = {
    fg = "#009de6"
  },
  LspSagaRenameBorder = {
    fg = "#3ba243"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#b41b1b"
  },
  LspSignatureActiveParameter = {
    bg = "#001824",
    bold = true
  },
  MatchParen = {
    bold = true,
    fg = "#e67a00"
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
    bg = "#e62727",
    fg = "#000000"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#5ca073",
    fg = "#000000"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#5ca073"
  },
  MiniDiffSignChange = {
    fg = "#376faa"
  },
  MiniDiffSignDelete = {
    fg = "#e62727"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#a2a2a2"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#0c0c0c",
    bold = true,
    fg = "#00aaca"
  },
  MiniHipatternsFixme = {
    bg = "#b41b1b",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsHack = {
    bg = "#a68c11",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsNote = {
    bg = "#00a7a2",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsTodo = {
    bg = "#00a7a2",
    bold = true,
    fg = "#000000"
  },
  MiniIconsAzure = {
    fg = "#00a7a2"
  },
  MiniIconsBlue = {
    fg = "#009de6"
  },
  MiniIconsCyan = {
    fg = "#00a7a2"
  },
  MiniIconsGreen = {
    fg = "#3ba243"
  },
  MiniIconsGrey = {
    fg = "#a2a2a2"
  },
  MiniIconsOrange = {
    fg = "#e67a00"
  },
  MiniIconsPurple = {
    fg = "#a654cc"
  },
  MiniIconsRed = {
    fg = "#b41b1b"
  },
  MiniIconsYellow = {
    fg = "#ccad15"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#2e2e2e",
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
    fg = "#00a7a2",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#e67a00",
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
    fg = "#00a7a2"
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
    fg = "#00a7a2"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#ccad15",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#009de6"
  },
  MiniStarterInactive = {
    fg = "#5c5c5c",
    italic = true
  },
  MiniStarterItem = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  MiniStarterItemBullet = {
    fg = "#00aaca"
  },
  MiniStarterItemPrefix = {
    fg = "#ccad15"
  },
  MiniStarterQuery = {
    fg = "#00a7a2"
  },
  MiniStarterSection = {
    fg = "#00bfe4"
  },
  MiniStatuslineDevinfo = {
    bg = "#313131",
    fg = "#959595"
  },
  MiniStatuslineFileinfo = {
    bg = "#313131",
    fg = "#959595"
  },
  MiniStatuslineFilename = {
    bg = "#1c1c1c",
    fg = "#959595"
  },
  MiniStatuslineInactive = {
    bg = "#0c0c0c",
    fg = "#009de6"
  },
  MiniStatuslineModeCommand = {
    bg = "#a68c11",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeInsert = {
    bg = "#3ba243",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeNormal = {
    bg = "#0077af",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeOther = {
    bg = "#00a7a2",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeReplace = {
    bg = "#b41b1b",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeVisual = {
    bg = "#ba5fe6",
    bold = true,
    fg = "#000000"
  },
  MiniSurround = {
    bg = "#e67a00",
    fg = "#000000"
  },
  MiniTablineCurrent = {
    bg = "#313131",
    fg = "#a2a2a2"
  },
  MiniTablineFill = {
    bg = "#000000"
  },
  MiniTablineHidden = {
    bg = "#0c0c0c",
    fg = "#585858"
  },
  MiniTablineModifiedCurrent = {
    bg = "#313131",
    fg = "#ccad15"
  },
  MiniTablineModifiedHidden = {
    bg = "#0c0c0c",
    fg = "#b39500"
  },
  MiniTablineModifiedVisible = {
    bg = "#0c0c0c",
    fg = "#ccad15"
  },
  MiniTablineTabpagesection = {
    bg = "#313131",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#b41b1b"
  },
  MiniTestPass = {
    bold = true,
    fg = "#3ba243"
  },
  MiniTrailspace = {
    bg = "#b41b1b"
  },
  ModeMsg = {
    bold = true,
    fg = "#959595"
  },
  MoreMsg = {
    fg = "#009de6"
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
    fg = "#a2a2a2"
  },
  NavicText = {
    bg = "NONE",
    fg = "#a2a2a2"
  },
  NeoTreeDimText = {
    fg = "#313131"
  },
  NeoTreeFileName = {
    fg = "#959595"
  },
  NeoTreeGitModified = {
    fg = "#e67a00"
  },
  NeoTreeGitStaged = {
    fg = "#2fbab6"
  },
  NeoTreeGitUntracked = {
    fg = "#ba5fe6"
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
    fg = "#0077af"
  },
  NeoTreeTabInactive = {
    bg = "#0a0a0a",
    fg = "#3e3e3e"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#0c0c0c",
    fg = "#009de6"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#0a0a0a",
    fg = "#000000"
  },
  NeogitBranch = {
    fg = "#ba5fe6"
  },
  NeogitDiffAddHighlight = {
    bg = "#002826",
    fg = "#5ca073"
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
    fg = "#a2a2a2"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#313131",
    fg = "#009de6"
  },
  NeogitRemote = {
    fg = "#a654cc"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#a654cc"
  },
  NeotestBorder = {
    fg = "#009de6"
  },
  NeotestDir = {
    fg = "#009de6"
  },
  NeotestExpandMarker = {
    fg = "#959595"
  },
  NeotestFailed = {
    fg = "#b41b1b"
  },
  NeotestFile = {
    fg = "#00a7a2"
  },
  NeotestFocused = {
    fg = "#ccad15"
  },
  NeotestIndent = {
    fg = "#959595"
  },
  NeotestMarked = {
    fg = "#009de6"
  },
  NeotestNamespace = {
    fg = "#009e99"
  },
  NeotestPassed = {
    fg = "#3ba243"
  },
  NeotestRunning = {
    fg = "#ccad15"
  },
  NeotestSkipped = {
    fg = "#009de6"
  },
  NeotestTarget = {
    fg = "#009de6"
  },
  NeotestTest = {
    fg = "#959595"
  },
  NeotestWinSelect = {
    fg = "#009de6"
  },
  NoiceCmdlineIconInput = {
    fg = "#ccad15"
  },
  NoiceCmdlineIconLua = {
    fg = "#00bfe4"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#ccad15"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#00bfe4"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#ccad15"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#00bfe4"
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
  NoiceFormatLevelError = {
    bg = "#120303",
    fg = "#b41b1b"
  },
  NoiceFormatLevelInfo = {
    bg = "#001110",
    fg = "#00a7a2"
  },
  NoiceFormatLevelWarn = {
    bg = "#141102",
    fg = "#ccad15"
  },
  NonText = {
    fg = "#3e3e3e"
  },
  Normal = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  NormalFloat = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  NormalNC = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  NormalSB = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  NotifyBackground = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  NotifyDEBUGBody = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  NotifyDEBUGBorder = {
    bg = "#000000",
    fg = "#1f1f1f"
  },
  NotifyDEBUGIcon = {
    fg = "#5c5c5c"
  },
  NotifyDEBUGTitle = {
    fg = "#5c5c5c"
  },
  NotifyERRORBody = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  NotifyERRORBorder = {
    bg = "#000000",
    fg = "#4d0505"
  },
  NotifyERRORIcon = {
    fg = "#b41b1b"
  },
  NotifyERRORTitle = {
    fg = "#b41b1b"
  },
  NotifyINFOBody = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  NotifyINFOBorder = {
    bg = "#000000",
    fg = "#003836"
  },
  NotifyINFOIcon = {
    fg = "#00a7a2"
  },
  NotifyINFOTitle = {
    fg = "#00a7a2"
  },
  NotifyTRACEBody = {
    bg = "#000000",
    fg = "#a2a2a2"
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
    fg = "#a2a2a2"
  },
  NotifyWARNBorder = {
    bg = "#000000",
    fg = "#4d4000"
  },
  NotifyWARNIcon = {
    fg = "#ccad15"
  },
  NotifyWARNTitle = {
    fg = "#ccad15"
  },
  Number = {
    fg = "#e67a00",
    italic = true
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#009de6"
  },
  NvimTreeGitDeleted = {
    fg = "#e62727"
  },
  NvimTreeGitDirty = {
    fg = "#376faa"
  },
  NvimTreeGitNew = {
    fg = "#5ca073"
  },
  NvimTreeImageFile = {
    fg = "#959595"
  },
  NvimTreeIndentMarker = {
    fg = "#313131"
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
    fg = "#0077af"
  },
  NvimTreeSpecialFile = {
    fg = "#a654cc",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#009de6"
  },
  NvimTreeWinSeparator = {
    bg = "#0c0c0c",
    fg = "#0c0c0c"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#00bfe4"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#e67a00"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#a654cc"
  },
  OctoStateChangesRequested = {
    bg = "#141102",
    fg = "#ccad15"
  },
  OctoStateClosed = {
    bg = "#120303",
    fg = "#b41b1b"
  },
  OctoStateMerged = {
    bg = "#150b1a",
    fg = "#ba5fe6"
  },
  OctoStateOpen = {
    bg = "#001110",
    fg = "#00a7a2"
  },
  OctoStatePending = {
    bg = "#141102",
    fg = "#ccad15"
  },
  OctoStatusColumn = {
    fg = "#00bfe4"
  },
  Operator = {
    fg = "#2ad3d3"
  },
  Pmenu = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  PmenuMatch = {
    bg = "#0c0c0c",
    fg = "#00bfe4"
  },
  PmenuMatchSel = {
    bg = "#363636",
    fg = "#00bfe4"
  },
  PmenuSbar = {
    bg = "#151515"
  },
  PmenuSel = {
    bg = "#363636"
  },
  PmenuThumb = {
    bg = "#313131"
  },
  PreProc = {
    fg = "#00e1e1"
  },
  Question = {
    fg = "#009de6"
  },
  QuickFixLine = {
    bg = "#003d5a",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#009de6"
  },
  RainbowDelimiterCyan = {
    fg = "#00e1e1"
  },
  RainbowDelimiterGreen = {
    fg = "#3ba243"
  },
  RainbowDelimiterOrange = {
    fg = "#e67a00"
  },
  RainbowDelimiterRed = {
    fg = "#b41b1b"
  },
  RainbowDelimiterViolet = {
    fg = "#a654cc"
  },
  RainbowDelimiterYellow = {
    fg = "#ccad15"
  },
  ReferencesCount = {
    fg = "#a654cc"
  },
  ReferencesIcon = {
    fg = "#009de6"
  },
  RenderMarkdownBullet = {
    fg = "#e67a00"
  },
  RenderMarkdownCode = {
    bg = "#0c0c0c"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#e67a00"
  },
  RenderMarkdownH1Bg = {
    bg = "#00111a"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#0077af"
  },
  RenderMarkdownH2Bg = {
    bg = "#1a1500"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#a68c11"
  },
  RenderMarkdownH3Bg = {
    bg = "#081509"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#3ba243"
  },
  RenderMarkdownH4Bg = {
    bg = "#001312"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#00a7a2"
  },
  RenderMarkdownH5Bg = {
    bg = "#150b1a"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#ba5fe6"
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
    fg = "#e67a00"
  },
  RenderMarkdownH8Bg = {
    bg = "#1a0404"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#b41b1b"
  },
  RenderMarkdownTableHead = {
    fg = "#b41b1b"
  },
  RenderMarkdownTableRow = {
    fg = "#e67a00"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#b41b1b"
  },
  ScrollbarErrorHandle = {
    bg = "#1c1c1c",
    fg = "#b41b1b"
  },
  ScrollbarHandle = {
    bg = "#1c1c1c",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#00a7a2"
  },
  ScrollbarHintHandle = {
    bg = "#1c1c1c",
    fg = "#00a7a2"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#00a7a2"
  },
  ScrollbarInfoHandle = {
    bg = "#1c1c1c",
    fg = "#00a7a2"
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
    fg = "#e67a00"
  },
  ScrollbarSearchHandle = {
    bg = "#1c1c1c",
    fg = "#e67a00"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#ccad15"
  },
  ScrollbarWarnHandle = {
    bg = "#1c1c1c",
    fg = "#ccad15"
  },
  Search = {
    bg = "#04081b"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#5ca073"
  },
  SidekickSignChange = {
    fg = "#376faa"
  },
  SidekickSignDelete = {
    fg = "#e62727"
  },
  SignColumn = {
    bg = "#000000",
    fg = "#313131"
  },
  SignColumnSB = {
    bg = "#0c0c0c",
    fg = "#313131"
  },
  SnacksDashboardDesc = {
    fg = "#00e1e1"
  },
  SnacksDashboardDir = {
    fg = "#3e3e3e"
  },
  SnacksDashboardFooter = {
    fg = "#00bfe4"
  },
  SnacksDashboardHeader = {
    fg = "#009de6"
  },
  SnacksDashboardIcon = {
    fg = "#00bfe4"
  },
  SnacksDashboardKey = {
    fg = "#e67a00"
  },
  SnacksDashboardSpecial = {
    fg = "#a654cc"
  },
  SnacksDiffConflict = {
    bg = "#141102",
    fg = "#ccad15"
  },
  SnacksDiffConflictLineNr = {
    bg = "#141102",
    fg = "#ccad15"
  },
  SnacksDiffHeader = {
    bg = "#001110",
    fg = "#00a7a2"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#00bfe4"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#001519",
    fg = "#00bfe4"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#00bfe4"
  },
  SnacksIndent = {
    fg = "#070707",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#009de6",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#ccad15",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#3ba243",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#00a7a2",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#ba5fe6",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#a654cc",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#e67a00",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#b41b1b",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#2e2e2e",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#ccad15"
  },
  SnacksInputIcon = {
    fg = "#00bfe4"
  },
  SnacksInputTitle = {
    fg = "#ccad15"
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
    fg = "#a2a2a2"
  },
  SnacksNotifierError = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  SnacksNotifierIconDebug = {
    fg = "#5c5c5c"
  },
  SnacksNotifierIconError = {
    fg = "#b41b1b"
  },
  SnacksNotifierIconInfo = {
    fg = "#00a7a2"
  },
  SnacksNotifierIconTrace = {
    fg = "#a654cc"
  },
  SnacksNotifierIconWarn = {
    fg = "#ccad15"
  },
  SnacksNotifierInfo = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  SnacksNotifierTitleDebug = {
    fg = "#5c5c5c"
  },
  SnacksNotifierTitleError = {
    fg = "#b41b1b"
  },
  SnacksNotifierTitleInfo = {
    fg = "#00a7a2"
  },
  SnacksNotifierTitleTrace = {
    fg = "#a654cc"
  },
  SnacksNotifierTitleWarn = {
    fg = "#ccad15"
  },
  SnacksNotifierTrace = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  SnacksNotifierWarn = {
    bg = "#000000",
    fg = "#a2a2a2"
  },
  SnacksPickerBoxTitle = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  SnacksPickerInputBorder = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  SnacksPickerInputTitle = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  SnacksPickerPickWin = {
    bg = "#007ab3",
    bold = true,
    fg = "#868686"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#bf4373",
    bold = true,
    fg = "#868686"
  },
  SnacksPickerSelected = {
    fg = "#bf4373"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#001519",
    fg = "#00bfe4"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#000609",
    fg = "#3e3e3e"
  },
  SnacksProfilerIconInfo = {
    bg = "#00404c",
    fg = "#00bfe4"
  },
  SnacksProfilerIconTrace = {
    bg = "#00121b",
    fg = "#3e3e3e"
  },
  SnacksZenIcon = {
    fg = "#a654cc"
  },
  Sneak = {
    bg = "#ba5fe6",
    fg = "#1c1c1c"
  },
  SneakScope = {
    bg = "#003d5a"
  },
  Special = {
    fg = "#00bfe4"
  },
  SpecialKey = {
    fg = "#3e3e3e"
  },
  SpellBad = {
    sp = "#b41b1b",
    undercurl = true
  },
  SpellCap = {
    sp = "#ccad15",
    undercurl = true
  },
  SpellLocal = {
    sp = "#00a7a2",
    undercurl = true
  },
  SpellRare = {
    sp = "#00a7a2",
    undercurl = true
  },
  Statement = {
    fg = "#ba5fe6"
  },
  StatusLine = {
    bg = "#0c0c0c",
    fg = "#959595"
  },
  StatusLineNC = {
    bg = "#0c0c0c",
    fg = "#313131"
  },
  String = {
    fg = "#3ba243"
  },
  Substitute = {
    bg = "#b41b1b",
    fg = "#000000"
  },
  SupermavenSuggestion = {
    fg = "#373737"
  },
  TabLine = {
    bg = "#0c0c0c",
    fg = "#313131"
  },
  TabLineFill = {
    bg = "#000000"
  },
  TabLineSel = {
    bg = "#030405",
    fg = "#a2a2a2"
  },
  TargetWord = {
    fg = "#00e1e1"
  },
  TelescopeBorder = {
    bg = "#0c0c0c",
    fg = "#00aaca"
  },
  TelescopeNormal = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  TelescopePromptBorder = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  TelescopePromptTitle = {
    bg = "#0c0c0c",
    fg = "#e67a00"
  },
  TelescopeResultsComment = {
    fg = "#3e3e3e"
  },
  Title = {
    bold = true,
    fg = "#0077af"
  },
  Todo = {
    bg = "#ccad15",
    fg = "#000000"
  },
  TreesitterContext = {
    bg = "#030405"
  },
  TreesitterContextLineNumber = {
    bg = "#030405",
    fg = "#313131"
  },
  TroubleCount = {
    bg = "#313131",
    fg = "#ba5fe6"
  },
  TroubleNormal = {
    bg = "#0c0c0c",
    fg = "#a2a2a2"
  },
  TroubleText = {
    fg = "#959595"
  },
  Type = {
    fg = "#ccad15"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#313131"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#ccad15"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#0077af"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#a68c11"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#3ba243"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#00a7a2"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#ba5fe6"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#a654cc"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#e67a00"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#b41b1b"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#ccad15"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#009de6"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#e67a00"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#009de6"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#3ba243"
  },
  Visual = {
    bg = "#003d5a"
  },
  VisualNOS = {
    bg = "#003d5a"
  },
  WarningMsg = {
    fg = "#ccad15"
  },
  WhichKey = {
    fg = "#00e1e1"
  },
  WhichKeyDesc = {
    fg = "#ba5fe6"
  },
  WhichKeyGroup = {
    fg = "#009de6"
  },
  WhichKeyNormal = {
    bg = "#0c0c0c"
  },
  WhichKeySeparator = {
    fg = "#5c5c5c"
  },
  WhichKeyValue = {
    fg = "#585858"
  },
  Whitespace = {
    fg = "#313131"
  },
  WildMenu = {
    bg = "#003d5a"
  },
  WinBar = {
    bg = "#030405",
    fg = "#828282"
  },
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#313131"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#001312",
    fg = "#00a7a2"
  },
  debugPC = {
    bg = "#0c0c0c"
  },
  diffAdded = {
    bg = "#002826",
    fg = "#5ca073"
  },
  diffChanged = {
    bg = "#00090d",
    fg = "#376faa"
  },
  diffFile = {
    fg = "#009de6"
  },
  diffIndexLine = {
    fg = "#ba5fe6"
  },
  diffLine = {
    fg = "#5c5c5c"
  },
  diffNewFile = {
    bg = "#002826",
    fg = "#00bfe4"
  },
  diffOldFile = {
    bg = "#400404",
    fg = "#00bfe4"
  },
  diffRemoved = {
    bg = "#400404",
    fg = "#e62727"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#b41b1b"
  },
  healthSuccess = {
    fg = "#2fbab6"
  },
  healthWarning = {
    fg = "#ccad15"
  },
  helpCommand = {
    bg = "#373737",
    fg = "#009de6"
  },
  helpExample = {
    fg = "#5c5c5c"
  },
  htmlH1 = {
    bold = true,
    fg = "#ba5fe6"
  },
  htmlH2 = {
    bold = true,
    fg = "#0077af"
  },
  illuminatedCurWord = {
    bg = "#040608"
  },
  illuminatedWord = {
    bg = "#040608"
  },
  lCursor = {
    bg = "#a2a2a2",
    fg = "#000000"
  },
  qfFileName = {
    fg = "#009de6"
  },
  qfLineNr = {
    fg = "#585858"
  }
}
