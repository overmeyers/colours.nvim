local M = {}

function M.set_highlights(palette, transparent)
	local groups = {
		-- Base UI
		Normal = { fg = palette.fg, bg = transparent and "NONE" or palette.bg },
		NormalFloat = { fg = palette.fg, bg = transparent and "NONE" or palette.bg_float },
		NormalNC = { fg = palette.fg, bg = transparent and "NONE" or palette.bg },

		-- Syntax
		Comment = { fg = palette.comment, italic = true },
		Constant = { fg = palette.constant },
		String = { fg = palette.string },
		Character = { fg = palette.string_alt },
		Number = { fg = palette.success },
		Boolean = { fg = palette.success, bold = true },
		Float = { fg = palette.success },
		Identifier = { fg = palette.fg },
		Function = { fg = palette.func },
		Statement = { fg = palette.keyword, bold = true },
		Conditional = { fg = palette.keyword, bold = true },
		Repeat = { fg = palette.keyword, bold = true },
		Label = { fg = palette.keyword },
		Operator = { fg = palette.operator },
		Keyword = { fg = palette.keyword, bold = true },
		Exception = { fg = palette.error, bold = true },
		PreProc = { fg = palette.func },
		Include = { fg = palette.func },
		Define = { fg = palette.func },
		Macro = { fg = palette.func },
		PreCondit = { fg = palette.func },
		Type = { fg = palette.type, bold = true },
		StorageClass = { fg = palette.type },
		Structure = { fg = palette.type },
		Typedef = { fg = palette.type },
		Special = { fg = palette.special },
		SpecialChar = { fg = palette.special },
		Tag = { fg = palette.func },
		Delimiter = { fg = palette.operator },
		SpecialComment = { fg = palette.comment, bold = true },
		Debug = { fg = palette.error },
		Underlined = { underline = true },
		Ignore = { fg = palette.comment },
		Error = { fg = palette.error, bold = true },
		Todo = { fg = palette.string, bold = true },

		-- Editor UI
		ColorColumn = { bg = palette.bg_accent },
		Conceal = { fg = palette.comment },
		Cursor = { fg = palette.bg, bg = palette.fg },
		lCursor = { fg = palette.bg, bg = palette.fg },
		CursorIM = { fg = palette.bg, bg = palette.fg },
		CursorColumn = { bg = palette.bg_accent },
		CursorLine = { bg = palette.bg_accent },
		Directory = { fg = palette.info },
		EndOfBuffer = { fg = palette.bg_accent },
		ErrorMsg = { fg = palette.error, bold = true },
		VertSplit = { fg = palette.bg_accent },
		WinSeparator = { fg = palette.bg_accent },
		Folded = { fg = palette.comment, bg = palette.bg_accent },
		FoldColumn = { fg = palette.comment },
		SignColumn = { fg = palette.fg, bg = transparent and "NONE" or palette.bg },
		IncSearch = { fg = palette.bg, bg = palette.warning, bold = true },
		Substitute = { fg = palette.bg, bg = palette.warning },
		LineNr = { fg = palette.fg_dark },
		CursorLineNr = { fg = palette.fg_bright, bold = true },
		MatchParen = { fg = palette.string_alt, bg = palette.bg_accent, bold = true },
		ModeMsg = { fg = palette.success, bold = true },
		MsgArea = { fg = palette.fg },
		MsgSeparator = { fg = palette.fg_dark, bg = palette.bg_accent },
		MoreMsg = { fg = palette.info, bold = true },
		NonText = { fg = palette.bg_accent },
		Question = { fg = palette.info, bold = true },
		QuickFixLine = { fg = palette.string, bold = true },
		Search = { fg = palette.bg, bg = palette.string },
		CurSearch = { fg = palette.bg, bg = palette.warning, bold = true },
		SpecialKey = { fg = palette.comment },
		SpellBad = { sp = palette.error, undercurl = true },
		SpellCap = { sp = palette.warning, undercurl = true },
		SpellLocal = { sp = palette.info, undercurl = true },
		SpellRare = { sp = palette.hint, undercurl = true },
		StatusLine = { fg = palette.fg, bg = palette.bg_accent },
		StatusLineNC = { fg = palette.fg_dark, bg = palette.bg_accent },
		TabLine = { fg = palette.fg_dark, bg = palette.bg_accent },
		TabLineFill = { fg = palette.fg_dark, bg = palette.bg_accent },
		TabLineSel = { fg = palette.fg, bg = palette.bg, bold = true },
		Title = { fg = palette.func, bold = true },
		Visual = { bg = palette.bg_float },
		VisualNOS = { bg = palette.bg_float },
		WarningMsg = { fg = palette.warning, bold = true },
		Whitespace = { fg = palette.bg_accent },
		WildMenu = { fg = palette.bg, bg = palette.func },
		WinBar = { fg = palette.fg, bold = true },
		WinBarNC = { fg = palette.fg_dark },

		-- Floating windows
		FloatBorder = { fg = palette.fg_dark, bg = transparent and "NONE" or palette.bg_float },
		FloatTitle = { fg = palette.func, bg = transparent and "NONE" or palette.bg_float, bold = true },
		FloatFooter = { fg = palette.fg_dark, bg = transparent and "NONE" or palette.bg_float },

		-- Popup menu
		Pmenu = { fg = palette.fg, bg = palette.bg_accent },
		PmenuSel = { fg = palette.bg, bg = palette.func },
		PmenuSbar = { bg = palette.bg_accent },
		PmenuThumb = { bg = palette.fg_dark },
		PmenuKind = { fg = palette.func, bg = palette.bg_accent },
		PmenuKindSel = { fg = palette.bg, bg = palette.func },
		PmenuExtra = { fg = palette.fg_dark, bg = palette.bg_accent },
		PmenuExtraSel = { fg = palette.bg, bg = palette.func },

		-- Diffs
		DiffAdd = { fg = palette.success, bg = palette.bg_accent },
		DiffChange = { fg = palette.warning, bg = palette.bg_accent },
		DiffDelete = { fg = palette.error, bg = palette.bg_accent },
		DiffText = { fg = palette.info, bg = palette.bg_accent, bold = true },

		-- LSP
		LspReferenceText = { bg = palette.bg_accent },
		LspReferenceRead = { bg = palette.bg_accent },
		LspReferenceWrite = { bg = palette.bg_accent, underline = true },
		LspSignatureActiveParameter = { fg = palette.string, bold = true },
		LspCodeLens = { fg = palette.comment },
		LspCodeLensSeparator = { fg = palette.comment },
		LspInlayHint = { fg = palette.comment, italic = true },

		-- Diagnostics
		DiagnosticError = { fg = palette.error },
		DiagnosticWarn = { fg = palette.warning },
		DiagnosticInfo = { fg = palette.info },
		DiagnosticHint = { fg = palette.hint },
		DiagnosticOk = { fg = palette.success },

		DiagnosticVirtualTextError = { fg = palette.error, italic = true },
		DiagnosticVirtualTextWarn = { fg = palette.warning, italic = true },
		DiagnosticVirtualTextInfo = { fg = palette.info, italic = true },
		DiagnosticVirtualTextHint = { fg = palette.hint, italic = true },
		DiagnosticVirtualTextOk = { fg = palette.success, italic = true },

		DiagnosticUnderlineError = { sp = palette.error, undercurl = true },
		DiagnosticUnderlineWarn = { sp = palette.warning, undercurl = true },
		DiagnosticUnderlineInfo = { sp = palette.info, undercurl = true },
		DiagnosticUnderlineHint = { sp = palette.hint, undercurl = true },
		DiagnosticUnderlineOk = { sp = palette.success, undercurl = true },

		DiagnosticFloatingError = { fg = palette.error },
		DiagnosticFloatingWarn = { fg = palette.warning },
		DiagnosticFloatingInfo = { fg = palette.info },
		DiagnosticFloatingHint = { fg = palette.hint },
		DiagnosticFloatingOk = { fg = palette.success },

		DiagnosticSignError = { fg = palette.error },
		DiagnosticSignWarn = { fg = palette.warning },
		DiagnosticSignInfo = { fg = palette.info },
		DiagnosticSignHint = { fg = palette.hint },
		DiagnosticSignOk = { fg = palette.success },

		DiagnosticUnnecessary = { fg = palette.comment, italic = true },
		DiagnosticDeprecated = { fg = palette.comment, strikethrough = true },

		-- Treesitter
		["@variable"] = { fg = palette.fg },
		["@variable.builtin"] = { fg = palette.keyword, italic = true },
		["@variable.parameter"] = { fg = palette.fg },
		["@variable.member"] = { fg = palette.fg },

		["@constant"] = { fg = palette.constant },
		["@constant.builtin"] = { fg = palette.constant, italic = true },
		["@constant.macro"] = { fg = palette.constant },

		["@module"] = { fg = palette.type },
		["@module.builtin"] = { fg = palette.type, italic = true },
		["@label"] = { fg = palette.keyword },

		["@string"] = { fg = palette.string },
		["@string.documentation"] = { fg = palette.comment, italic = true },
		["@string.regexp"] = { fg = palette.string_alt },
		["@string.escape"] = { fg = palette.special },
		["@string.special"] = { fg = palette.special },
		["@string.special.symbol"] = { fg = palette.constant },
		["@string.special.url"] = { fg = palette.info, underline = true },
		["@string.special.path"] = { fg = palette.info },

		["@character"] = { fg = palette.string_alt },
		["@character.special"] = { fg = palette.special },

		["@boolean"] = { fg = palette.success, bold = true },
		["@number"] = { fg = palette.success },
		["@number.float"] = { fg = palette.success },

		["@type"] = { fg = palette.type },
		["@type.builtin"] = { fg = palette.type, italic = true },
		["@type.definition"] = { fg = palette.type },

		["@attribute"] = { fg = palette.func },
		["@attribute.builtin"] = { fg = palette.func, italic = true },
		["@property"] = { fg = palette.fg },

		["@function"] = { fg = palette.func },
		["@function.builtin"] = { fg = palette.func, italic = true },
		["@function.call"] = { fg = palette.func },
		["@function.macro"] = { fg = palette.func },
		["@function.method"] = { fg = palette.func },
		["@function.method.call"] = { fg = palette.func },

		["@constructor"] = { fg = palette.type },
		["@operator"] = { fg = palette.operator },

		["@keyword"] = { fg = palette.keyword, bold = true },
		["@keyword.coroutine"] = { fg = palette.keyword, bold = true },
		["@keyword.function"] = { fg = palette.keyword, bold = true },
		["@keyword.operator"] = { fg = palette.keyword },
		["@keyword.import"] = { fg = palette.func },
		["@keyword.type"] = { fg = palette.keyword },
		["@keyword.modifier"] = { fg = palette.keyword },
		["@keyword.repeat"] = { fg = palette.keyword, bold = true },
		["@keyword.return"] = { fg = palette.keyword, bold = true },
		["@keyword.debug"] = { fg = palette.error },
		["@keyword.exception"] = { fg = palette.error, bold = true },
		["@keyword.conditional"] = { fg = palette.keyword, bold = true },
		["@keyword.conditional.ternary"] = { fg = palette.keyword },
		["@keyword.directive"] = { fg = palette.func },
		["@keyword.directive.define"] = { fg = palette.func },

		["@punctuation.delimiter"] = { fg = palette.operator },
		["@punctuation.bracket"] = { fg = palette.operator },
		["@punctuation.special"] = { fg = palette.special },

		["@comment"] = { fg = palette.comment, italic = true },
		["@comment.documentation"] = { fg = palette.comment, italic = true },
		["@comment.error"] = { fg = palette.error, bold = true },
		["@comment.warning"] = { fg = palette.warning, bold = true },
		["@comment.todo"] = { fg = palette.string, bold = true },
		["@comment.note"] = { fg = palette.info, bold = true },

		["@markup.strong"] = { bold = true },
		["@markup.italic"] = { italic = true },
		["@markup.strikethrough"] = { strikethrough = true },
		["@markup.underline"] = { underline = true },

		["@markup.heading"] = { fg = palette.func, bold = true },
		["@markup.heading.1"] = { fg = palette.func, bold = true },
		["@markup.heading.2"] = { fg = palette.keyword, bold = true },
		["@markup.heading.3"] = { fg = palette.string, bold = true },
		["@markup.heading.4"] = { fg = palette.success, bold = true },
		["@markup.heading.5"] = { fg = palette.info, bold = true },
		["@markup.heading.6"] = { fg = palette.fg, bold = true },

		["@markup.quote"] = { fg = palette.comment, italic = true },
		["@markup.math"] = { fg = palette.special },

		["@markup.link"] = { fg = palette.info },
		["@markup.link.label"] = { fg = palette.func },
		["@markup.link.url"] = { fg = palette.info, underline = true },

		["@markup.raw"] = { fg = palette.special },
		["@markup.raw.block"] = { fg = palette.fg },

		["@markup.list"] = { fg = palette.keyword },
		["@markup.list.checked"] = { fg = palette.success },
		["@markup.list.unchecked"] = { fg = palette.fg_dark },

		["@diff.plus"] = { fg = palette.success },
		["@diff.minus"] = { fg = palette.error },
		["@diff.delta"] = { fg = palette.warning },

		["@tag"] = { fg = palette.func },
		["@tag.attribute"] = { fg = palette.type },
		["@tag.delimiter"] = { fg = palette.operator },

		["@none"] = {},
		["@conceal"] = { fg = palette.comment },

		["@spell"] = {},
		["@nospell"] = {},
	}

	for group, opts in pairs(groups) do
		vim.api.nvim_set_hl(0, group, opts)
	end
end

return M