-- Vesper colorscheme for Neovim
-- Matched directly to ~/.config/zed/themes/vesper.json

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "vesper"

local c = {
  -- Surfaces & Chrome
  bg = "#101010",
  bg_inactive = "#0a0a0a",
  bg_bar = "#111111",
  bg_float = "#161616",
  bg_hover = "#1c1c1c",
  bg_active = "#232323",
  color_column = "#161616",
  indent = "#1f1f1f",
  indent_active = "#383838",
  border = "#1f1f1f",
  border_dim = "#1a1a1a",
  invisible = "#282828",

  -- Foregrounds
  fg = "#ffffff",
  fg_punct = "#c4c4c4",
  fg_muted = "#a0a0a0",
  fg_lineno = "#8c8c8c",
  fg_comment = "#898989",
  fg_placeholder = "#7e7e7e",
  fg_disabled = "#5a5a5a",

  -- Signature Accents
  purple = "#eab3eb",
  peach = "#f7cca7",
  mint = "#aaf8e0",
  red = "#ff8080",
  blue = "#b9aeda",
  pink = "#f591b2",
  magenta = "#ecaad6",

  -- Pre-blended translucent backgrounds over #101010 (from vesper.json)
  sel = "#333333",            -- #ffffff25
  search_bg = "#45382e",      -- #ffc79938
  hl_bracket = "#2d2d2d",     -- #ffffff1f
  hl_read = "#262626",        -- #ffffff18
  hl_write = "#342c24",       -- #ffc79926
  err_bg = "#2d1e1e",         -- #ff80801f
  warn_bg = "#2c2722",        -- #f7cca71f
  ok_bg = "#232c29",          -- #aaf8e01f
  info_bg = "#252329",        -- #b9aeda1f
  hint_bg = "#1d1d1d",        -- #7e7e7e1f
  diff_add_bg = "#26312d",    -- #aaf8e024
  diff_chg_bg = "#312b25",    -- #f7cca724
  diff_del_bg = "#322020",    -- #ff808024
}

local hl = vim.api.nvim_set_hl
local function set(group, spec)
  hl(0, group, spec)
end

-- Core UI
set("Normal", { fg = c.fg, bg = c.bg })
set("NormalNC", { fg = c.fg, bg = c.bg })
set("NormalFloat", { fg = c.fg, bg = c.bg_float })
set("FloatBorder", { fg = c.border, bg = c.bg_float })
set("FloatTitle", { fg = c.peach, bg = c.bg_float, bold = true })
set("FloatFooter", { fg = c.fg_muted, bg = c.bg_float })
set("WinSeparator", { fg = c.border, bg = c.bg })
set("VertSplit", { link = "WinSeparator" })
set("ColorColumn", { bg = c.color_column })
set("Conceal", { fg = c.fg_placeholder })
set("Cursor", { fg = c.bg, bg = c.peach })
set("lCursor", { fg = c.bg, bg = c.peach })
set("CursorIM", { fg = c.bg, bg = c.peach })
set("TermCursor", { fg = c.bg, bg = c.peach })
set("TermCursorNC", { fg = c.bg, bg = c.fg_placeholder })
set("CursorColumn", { bg = c.bg_hover })
set("CursorLine", { bg = c.bg_hover })
set("CursorLineNr", { fg = c.fg, bg = c.bg_hover })
set("LineNr", { fg = c.fg_lineno, bg = c.bg })
set("LineNrAbove", { link = "LineNr" })
set("LineNrBelow", { link = "LineNr" })
set("SignColumn", { fg = c.fg_lineno, bg = c.bg })
set("FoldColumn", { fg = c.fg_disabled, bg = c.bg })
set("Folded", { fg = c.fg_muted, bg = c.bg_float })
set("MatchParen", { bg = c.hl_bracket, bold = true })
set("NonText", { fg = c.invisible })
set("EndOfBuffer", { fg = c.bg })
set("SpecialKey", { fg = c.invisible })
set("Whitespace", { fg = c.invisible })
set("Directory", { fg = c.peach })
set("Title", { fg = c.peach, bold = true })
set("ErrorMsg", { fg = c.red })
set("WarningMsg", { fg = c.peach })
set("MoreMsg", { fg = c.mint })
set("ModeMsg", { fg = c.fg_muted })
set("MsgArea", { fg = c.fg, bg = c.bg })
set("MsgSeparator", { fg = c.border, bg = c.bg })
set("Question", { fg = c.mint })
set("QuickFixLine", { bg = c.bg_active, bold = true })
set("Visual", { bg = c.sel })
set("VisualNOS", { bg = c.sel })
set("Search", { bg = c.search_bg, fg = c.fg })
set("IncSearch", { bg = c.peach, fg = c.bg })
set("CurSearch", { bg = c.peach, fg = c.bg, bold = true })
set("Substitute", { bg = c.purple, fg = c.bg })
set("WildMenu", { bg = c.bg_active, fg = c.fg })

-- Popup menu
set("Pmenu", { fg = c.fg, bg = c.bg_float })
set("PmenuSel", { fg = c.fg, bg = c.bg_active })
set("PmenuSbar", { bg = c.bg_float })
set("PmenuThumb", { bg = "#383838" })
set("PmenuKind", { fg = c.peach, bg = c.bg_float })
set("PmenuKindSel", { fg = c.peach, bg = c.bg_active })
set("PmenuExtra", { fg = c.fg_muted, bg = c.bg_float })
set("PmenuExtraSel", { fg = c.fg_muted, bg = c.bg_active })
set("PmenuMatch", { fg = c.peach, bold = true })
set("PmenuMatchSel", { fg = c.peach, bg = c.bg_active, bold = true })

-- Statusline / Tabline / Winbar
set("StatusLine", { fg = c.fg_muted, bg = c.bg })
set("StatusLineNC", { fg = c.fg_disabled, bg = c.bg_inactive })
set("TabLine", { fg = c.fg_muted, bg = c.bg })
set("TabLineFill", { bg = c.bg_bar })
set("TabLineSel", { fg = c.fg, bg = c.bg_bar, bold = true })
set("WinBar", { fg = c.fg_muted, bg = c.bg_bar })
set("WinBarNC", { fg = c.fg_disabled, bg = c.bg_inactive })
set("SpellBad", { sp = c.red, undercurl = true })
set("SpellCap", { sp = c.peach, undercurl = true })
set("SpellLocal", { sp = c.blue, undercurl = true })
set("SpellRare", { sp = c.purple, undercurl = true })

-- Diff & VCS
set("Added", { fg = c.mint })
set("Changed", { fg = c.peach })
set("Removed", { fg = c.red })
set("DiffAdd", { bg = c.diff_add_bg })
set("DiffChange", { bg = c.diff_chg_bg })
set("DiffDelete", { fg = c.red, bg = c.diff_del_bg })
set("DiffText", { bg = c.search_bg })

-- Diagnostics
set("DiagnosticError", { fg = c.red })
set("DiagnosticWarn", { fg = c.peach })
set("DiagnosticInfo", { fg = c.blue })
set("DiagnosticHint", { fg = c.fg_comment })
set("DiagnosticOk", { fg = c.mint })
set("DiagnosticVirtualTextError", { fg = c.red, bg = c.err_bg })
set("DiagnosticVirtualTextWarn", { fg = c.peach, bg = c.warn_bg })
set("DiagnosticVirtualTextInfo", { fg = c.blue, bg = c.info_bg })
set("DiagnosticVirtualTextHint", { fg = c.fg_comment, bg = c.hint_bg })
set("DiagnosticVirtualTextOk", { fg = c.mint, bg = c.ok_bg })
set("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
set("DiagnosticUnderlineWarn", { sp = c.peach, undercurl = true })
set("DiagnosticUnderlineInfo", { sp = c.blue, undercurl = true })
set("DiagnosticUnderlineHint", { sp = c.fg_placeholder, undercurl = true })
set("DiagnosticUnderlineOk", { sp = c.mint, undercurl = true })
set("DiagnosticFloatingError", { fg = c.red, bg = c.bg_float })
set("DiagnosticFloatingWarn", { fg = c.peach, bg = c.bg_float })
set("DiagnosticFloatingInfo", { fg = c.blue, bg = c.bg_float })
set("DiagnosticFloatingHint", { fg = c.fg_comment, bg = c.bg_float })
set("DiagnosticFloatingOk", { fg = c.mint, bg = c.bg_float })
set("DiagnosticUnnecessary", { fg = c.fg_placeholder })
set("DiagnosticDeprecated", { fg = c.fg_placeholder, strikethrough = true })

-- LSP
set("LspReferenceText", { bg = c.hl_read })
set("LspReferenceRead", { bg = c.hl_read })
set("LspReferenceWrite", { bg = c.hl_write })
set("LspInlayHint", { fg = c.fg_placeholder, bg = c.bg, italic = true })
set("LspSignatureActiveParameter", { fg = c.peach, bg = c.bg_active, bold = true })
set("LspCodeLens", { fg = c.fg_placeholder })
set("LspCodeLensSeparator", { fg = c.fg_disabled })

-- Standard Vim Syntax
set("Comment", { fg = c.fg_comment })
set("Constant", { fg = c.peach })
set("String", { fg = c.mint })
set("Character", { fg = c.mint })
set("Number", { fg = c.peach })
set("Boolean", { fg = c.peach })
set("Float", { fg = c.peach })
set("Identifier", { fg = c.fg })
set("Function", { fg = c.peach })
set("Statement", { fg = c.purple })
set("Conditional", { fg = c.purple })
set("Repeat", { fg = c.purple })
set("Label", { fg = c.purple })
set("Operator", { fg = c.purple })
set("Keyword", { fg = c.purple })
set("Exception", { fg = c.purple })
set("PreProc", { fg = c.purple })
set("Include", { fg = c.purple })
set("Define", { fg = c.purple })
set("Macro", { fg = c.peach })
set("PreCondit", { fg = c.purple })
set("Type", { fg = c.peach })
set("StorageClass", { fg = c.purple })
set("Structure", { fg = c.peach })
set("Typedef", { fg = c.peach })
set("Special", { fg = c.peach })
set("SpecialChar", { fg = c.peach })
set("Tag", { fg = c.fg })
set("Delimiter", { fg = c.fg_punct })
set("SpecialComment", { fg = c.fg_comment })
set("Debug", { fg = c.red })
set("Underlined", { fg = c.mint, underline = true })
set("Ignore", { fg = c.fg_disabled })
set("Error", { fg = c.red })
set("Todo", { fg = c.bg, bg = c.peach, bold = true })

-- Tree-sitter (1:1 mapping with Zed vesper.json)
set("@comment", { fg = c.fg_comment })
set("@comment.documentation", { fg = c.fg_comment })
set("@comment.error", { fg = c.red, bold = true })
set("@comment.warning", { fg = c.peach, bold = true })
set("@comment.todo", { fg = c.bg, bg = c.peach, bold = true })
set("@comment.note", { fg = c.blue, bold = true })

set("@keyword", { fg = c.purple })
set("@keyword.coroutine", { fg = c.purple })
set("@keyword.function", { fg = c.purple })
set("@keyword.operator", { fg = c.purple })
set("@keyword.import", { fg = c.purple })
set("@keyword.type", { fg = c.purple })
set("@keyword.modifier", { fg = c.purple })
set("@keyword.repeat", { fg = c.purple })
set("@keyword.return", { fg = c.purple })
set("@keyword.debug", { fg = c.purple })
set("@keyword.exception", { fg = c.purple })
set("@keyword.conditional", { fg = c.purple })
set("@keyword.conditional.ternary", { fg = c.purple })
set("@keyword.directive", { fg = c.purple })
set("@keyword.directive.define", { fg = c.purple })
set("@operator", { fg = c.purple })
set("@label", { fg = c.purple })

set("@string", { fg = c.mint })
set("@string.documentation", { fg = c.fg_comment })
set("@string.regexp", { fg = c.mint })
set("@string.escape", { fg = c.peach })
set("@string.special", { fg = c.peach })
set("@string.special.symbol", { fg = c.mint })
set("@string.special.url", { fg = c.mint, underline = true })
set("@character", { fg = c.mint })
set("@character.special", { fg = c.peach })

set("@boolean", { fg = c.peach })
set("@number", { fg = c.peach })
set("@number.float", { fg = c.peach })
set("@constant", { fg = c.peach })
set("@constant.builtin", { fg = c.peach })
set("@constant.macro", { fg = c.peach })

set("@function", { fg = c.peach })
set("@function.builtin", { fg = c.peach })
set("@function.call", { fg = c.fg })
set("@function.macro", { fg = c.peach })
set("@function.method", { fg = c.peach })
set("@function.method.call", { fg = c.fg })

set("@attribute", { fg = c.peach })
set("@attribute.builtin", { fg = c.peach })
set("@constructor", { fg = c.fg })
set("@type", { fg = c.peach })
set("@type.builtin", { fg = c.peach })
set("@type.definition", { fg = c.peach })
set("@module", { fg = c.fg })
set("@module.builtin", { fg = c.peach })

set("@variable", { fg = c.fg })
set("@variable.builtin", { fg = c.fg })
set("@variable.parameter", { fg = c.fg })
set("@variable.parameter.builtin", { fg = c.fg })
set("@variable.member", { fg = c.fg })
set("@property", { fg = c.fg })

set("@punctuation", { fg = c.fg_punct })
set("@punctuation.delimiter", { fg = c.fg_punct })
set("@punctuation.bracket", { fg = c.fg_punct })
set("@punctuation.special", { fg = c.peach })

set("@tag", { fg = c.fg })
set("@tag.builtin", { fg = c.fg })
set("@tag.attribute", { fg = c.peach })
set("@tag.delimiter", { fg = c.fg_muted })

set("@markup.strong", { fg = c.fg, bold = true })
set("@markup.italic", { fg = c.fg, italic = true })
set("@markup.strikethrough", { fg = c.fg_muted, strikethrough = true })
set("@markup.underline", { underline = true })
set("@markup.heading", { fg = c.peach, bold = true })
set("@markup.quote", { fg = c.fg_muted, italic = true })
set("@markup.math", { fg = c.peach })
set("@markup.link", { fg = c.mint })
set("@markup.link.label", { fg = c.mint })
set("@markup.link.url", { fg = c.mint, underline = true })
set("@markup.raw", { fg = c.mint })
set("@markup.list", { fg = c.peach })
set("@markup.list.checked", { fg = c.mint })
set("@markup.list.unchecked", { fg = c.fg_placeholder })

set("@diff.plus", { fg = c.mint })
set("@diff.minus", { fg = c.red })
set("@diff.delta", { fg = c.peach })

-- LSP Semantic Tokens (preserve Tree-sitter def vs call split)
set("@lsp.type.class", { fg = c.peach })
set("@lsp.type.enum", { fg = c.peach })
set("@lsp.type.interface", { fg = c.peach })
set("@lsp.type.struct", { fg = c.peach })
set("@lsp.type.type", { fg = c.peach })
set("@lsp.type.typeParameter", { fg = c.peach })
set("@lsp.type.namespace", { fg = c.fg })
set("@lsp.type.parameter", { fg = c.fg })
set("@lsp.type.property", { fg = c.fg })
set("@lsp.type.variable", { fg = c.fg })
set("@lsp.type.enumMember", { fg = c.peach })
set("@lsp.type.macro", { fg = c.peach })
set("@lsp.type.decorator", { fg = c.peach })
set("@lsp.type.annotation", { fg = c.peach })
set("@lsp.type.keyword", { fg = c.purple })
set("@lsp.type.operator", { fg = c.purple })
set("@lsp.type.number", { fg = c.peach })
set("@lsp.type.string", { fg = c.mint })
set("@lsp.type.comment", {})
set("@lsp.type.function", {})
set("@lsp.type.method", {})
set("@lsp.typemod.variable.readonly", { fg = c.peach })
set("@lsp.typemod.variable.constant", { fg = c.peach })
set("@lsp.typemod.function.declaration", { fg = c.peach })
set("@lsp.typemod.method.declaration", { fg = c.peach })
set("@lsp.typemod.function.defaultLibrary", { fg = c.peach })
set("@lsp.typemod.type.defaultLibrary", { fg = c.peach })

-- Plugins: mini.statusline
set("MiniStatuslineModeNormal", { fg = c.bg, bg = c.peach, bold = true })
set("MiniStatuslineModeInsert", { fg = c.bg, bg = c.mint, bold = true })
set("MiniStatuslineModeVisual", { fg = c.bg, bg = c.purple, bold = true })
set("MiniStatuslineModeReplace", { fg = c.bg, bg = c.red, bold = true })
set("MiniStatuslineModeCommand", { fg = c.bg, bg = c.blue, bold = true })
set("MiniStatuslineModeOther", { fg = c.bg, bg = c.pink, bold = true })
set("MiniStatuslineDevinfo", { fg = c.fg_muted, bg = c.bg_float })
set("MiniStatuslineFilename", { fg = c.fg, bg = c.bg })
set("MiniStatuslineFileinfo", { fg = c.fg_muted, bg = c.bg_float })
set("MiniStatuslineInactive", { fg = c.fg_disabled, bg = c.bg_inactive })

-- Plugins: blink.cmp
set("BlinkCmpMenu", { fg = c.fg, bg = c.bg_float })
set("BlinkCmpMenuBorder", { fg = c.border, bg = c.bg_float })
set("BlinkCmpMenuSelection", { bg = c.bg_active })
set("BlinkCmpLabel", { fg = c.fg })
set("BlinkCmpLabelMatch", { fg = c.peach, bold = true })
set("BlinkCmpLabelDeprecated", { fg = c.fg_placeholder, strikethrough = true })
set("BlinkCmpLabelDetail", { fg = c.fg_muted })
set("BlinkCmpLabelDescription", { fg = c.fg_muted })
set("BlinkCmpSource", { fg = c.fg_placeholder })
set("BlinkCmpGhostText", { fg = c.fg_placeholder, italic = true })
set("BlinkCmpDoc", { fg = c.fg, bg = c.bg_float })
set("BlinkCmpDocBorder", { fg = c.border, bg = c.bg_float })
set("BlinkCmpDocSeparator", { fg = c.border, bg = c.bg_float })
set("BlinkCmpSignatureHelp", { fg = c.fg, bg = c.bg_float })
set("BlinkCmpSignatureHelpBorder", { fg = c.border, bg = c.bg_float })
set("BlinkCmpSignatureHelpActiveParameter", { fg = c.peach, bold = true })
set("BlinkCmpKind", { fg = c.peach })
set("BlinkCmpKindKeyword", { fg = c.purple })
set("BlinkCmpKindOperator", { fg = c.purple })
set("BlinkCmpKindFunction", { fg = c.peach })
set("BlinkCmpKindMethod", { fg = c.peach })
set("BlinkCmpKindConstant", { fg = c.peach })
set("BlinkCmpKindValue", { fg = c.peach })
set("BlinkCmpKindEnumMember", { fg = c.peach })
set("BlinkCmpKindText", { fg = c.mint })
set("BlinkCmpKindVariable", { fg = c.fg })
set("BlinkCmpKindField", { fg = c.fg })
set("BlinkCmpKindProperty", { fg = c.fg })
set("BlinkCmpKindClass", { fg = c.fg })
set("BlinkCmpKindStruct", { fg = c.fg })
set("BlinkCmpKindInterface", { fg = c.fg })
set("BlinkCmpKindModule", { fg = c.fg })

-- Plugins: snacks.nvim
set("SnacksIndent", { fg = c.indent })
set("SnacksIndentScope", { fg = c.indent_active })
set("SnacksIndentChunk", { fg = c.peach })
set("SnacksPicker", { fg = c.fg, bg = c.bg_float })
set("SnacksPickerBorder", { fg = c.border, bg = c.bg_float })
set("SnacksPickerTitle", { fg = c.peach, bg = c.bg_float, bold = true })
set("SnacksPickerPrompt", { fg = c.peach })
set("SnacksPickerMatch", { fg = c.peach, bold = true })
set("SnacksPickerDir", { fg = c.fg_muted })
set("SnacksPickerFile", { fg = c.fg })
set("SnacksPickerSelected", { fg = c.purple, bg = c.bg_active })
set("SnacksNotifierInfo", { fg = c.blue, bg = c.bg_float })
set("SnacksNotifierWarn", { fg = c.peach, bg = c.bg_float })
set("SnacksNotifierError", { fg = c.red, bg = c.bg_float })
set("SnacksNotifierDebug", { fg = c.fg_muted, bg = c.bg_float })
set("SnacksNotifierTrace", { fg = c.purple, bg = c.bg_float })

-- Plugins: nvim-treesitter-context
set("TreesitterContext", { bg = c.bg_float })
set("TreesitterContextLineNumber", { fg = c.fg_lineno, bg = c.bg_float })
set("TreesitterContextBottom", { sp = c.border, underline = true })

-- Plugins: which-key, oil, glance, git, hlslens, lazy, mason
set("WhichKey", { fg = c.peach })
set("WhichKeyGroup", { fg = c.purple })
set("WhichKeyDesc", { fg = c.fg })
set("WhichKeySeparator", { fg = c.fg_placeholder })
set("WhichKeyNormal", { bg = c.bg_float })
set("WhichKeyBorder", { fg = c.border, bg = c.bg_float })

set("OilDir", { fg = c.peach })
set("OilFile", { fg = c.fg })
set("OilLink", { fg = c.mint })
set("OilCreate", { fg = c.mint })
set("OilDelete", { fg = c.red })
set("OilChange", { fg = c.peach })
set("OilCopy", { fg = c.blue })
set("OilMove", { fg = c.purple })
set("OilRestore", { fg = c.mint })

set("GlanceWinBarFilename", { fg = c.fg, bg = c.bg_bar, bold = true })
set("GlanceWinBarFilepath", { fg = c.fg_muted, bg = c.bg_bar })
set("GlanceWinBarTitle", { fg = c.peach, bg = c.bg_bar, bold = true })
set("GlanceListNormal", { fg = c.fg, bg = c.bg_float })
set("GlanceListFilename", { fg = c.fg })
set("GlanceListFilepath", { fg = c.fg_muted })
set("GlanceListMatch", { fg = c.peach, bold = true })
set("GlanceListCursorLine", { bg = c.bg_active })
set("GlancePreviewNormal", { fg = c.fg, bg = c.bg })
set("GlancePreviewMatch", { bg = c.search_bg })
set("GlancePreviewCursorLine", { bg = c.bg_hover })
set("GlanceBorderTop", { fg = c.border, bg = c.bg_bar })
set("GlanceListBorderBottom", { fg = c.border, bg = c.bg_float })
set("GlancePreviewBorderBottom", { fg = c.border, bg = c.bg })

set("GitSignsAdd", { fg = c.mint })
set("GitSignsChange", { fg = c.peach })
set("GitSignsDelete", { fg = c.red })
set("GitSignsCurrentLineBlame", { fg = c.fg_placeholder, italic = true })

set("HlSearchNear", { bg = c.peach, fg = c.bg, bold = true })
set("HlSearchLens", { fg = c.fg_muted, bg = c.bg_float })
set("HlSearchLensNear", { fg = c.peach, bg = c.bg_float, bold = true })

set("TodoBgTODO", { fg = c.bg, bg = c.peach, bold = true })
set("TodoFgTODO", { fg = c.peach })
set("TodoBgFIX", { fg = c.bg, bg = c.red, bold = true })
set("TodoFgFIX", { fg = c.red })
set("TodoBgNOTE", { fg = c.bg, bg = c.blue, bold = true })
set("TodoFgNOTE", { fg = c.blue })
set("TodoBgHACK", { fg = c.bg, bg = c.purple, bold = true })
set("TodoFgHACK", { fg = c.purple })
set("TodoBgWARN", { fg = c.bg, bg = c.peach, bold = true })
set("TodoFgWARN", { fg = c.peach })

set("LazyNormal", { fg = c.fg, bg = c.bg_float })
set("LazyH1", { fg = c.bg, bg = c.peach, bold = true })
set("LazyButton", { fg = c.fg, bg = c.bg_active })
set("LazyButtonActive", { fg = c.bg, bg = c.peach, bold = true })
set("MasonNormal", { fg = c.fg, bg = c.bg_float })
set("MasonHeader", { fg = c.bg, bg = c.peach, bold = true })
set("MasonHighlight", { fg = c.peach })

-- Terminal ANSI 0-15 (exact match with Zed vesper.json / Ghostty Vesper)
vim.g.terminal_color_0 = "#101010"
vim.g.terminal_color_1 = "#f5a191"
vim.g.terminal_color_2 = "#90b99f"
vim.g.terminal_color_3 = "#e6b99d"
vim.g.terminal_color_4 = "#aca1cf"
vim.g.terminal_color_5 = "#e29eca"
vim.g.terminal_color_6 = "#ea83a5"
vim.g.terminal_color_7 = "#a0a0a0"
vim.g.terminal_color_8 = "#7e7e7e"
vim.g.terminal_color_9 = "#ff8080"
vim.g.terminal_color_10 = "#99ffe4"
vim.g.terminal_color_11 = "#ffc799"
vim.g.terminal_color_12 = "#b9aeda"
vim.g.terminal_color_13 = "#ecaad6"
vim.g.terminal_color_14 = "#f591b2"
vim.g.terminal_color_15 = "#ffffff"
