-- Takopi Noir: transparent, ivory-first, rose/pink syntax with sparse teal.
-- Ghostty controls terminal opacity; this colorscheme controls Neovim highlights.
vim.cmd("highlight clear")
vim.o.termguicolors = true
vim.g.colors_name = "takopi-noir"

local c = {
  bg = "#101011",
  charcoal = "#242124",
  ivory = "#FAF7F4", -- primary: variables and main expressions
  soft_white = "#C8C0C9", -- secondary: calls, operators and punctuation
  pink = "#DCA6BC", -- types and definitions
  rose = "#E2657C", -- keywords and control flow
  bright_rose = "#FF708D", -- warnings, errors, urgent emphasis only
  comment = "#928B92", -- clearly darker than secondary white
  teal = "#89ADB7", -- strings
  bright_teal = "#A4C9DE", -- escapes and occasional info
  dim = "#676166", -- line numbers and inactive UI
  border = "#494244",
  selection = "#503A48",
}

local function hi(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

local function paint(groups, fg, extra)
  for _, group in ipairs(groups) do
    local spec = { fg = fg }
    for key, value in pairs(extra or {}) do
      spec[key] = value
    end
    hi(group, spec)
  end
end

-- Editor and navigation. Main surfaces remain transparent.
paint({ "Normal", "NormalNC", "NormalFloat", "NormalSB" }, c.ivory, { bg = "NONE" })
paint({ "FloatBorder", "WinSeparator", "VertSplit" }, c.border, { bg = "NONE" })
paint({ "SignColumn", "FoldColumn", "EndOfBuffer", "TabLineFill" }, nil, { bg = "NONE" })
hi("LineNr", { fg = c.dim, bg = "NONE" })
hi("CursorLineNr", { fg = c.pink, bg = "NONE", bold = true })
hi("CursorLine", { bg = "NONE" })
hi("StatusLine", { fg = c.soft_white, bg = "NONE" })
hi("StatusLineNC", { fg = c.dim, bg = "NONE" })
hi("TabLine", { fg = c.comment, bg = "NONE" })
hi("TabLineSel", { fg = c.pink, bg = "NONE", bold = true })
hi("WinBar", { fg = c.ivory, bg = "NONE" })
hi("WinBarNC", { fg = c.comment, bg = "NONE" })
hi("Visual", { bg = c.selection })
hi("Search", { fg = c.bg, bg = c.pink })
hi("IncSearch", { fg = c.bg, bg = c.bright_rose })
hi("CurSearch", { fg = c.bg, bg = c.bright_rose })
hi("MatchParen", { fg = c.pink, bold = true, underline = true })
hi("Pmenu", { fg = c.ivory, bg = c.charcoal })
hi("PmenuSel", { fg = c.bg, bg = c.pink })
hi("PmenuSbar", { bg = c.charcoal })
hi("PmenuThumb", { bg = c.comment })

-- Vim syntax fallback. Calls are secondary white; definitions get pink below.
paint({ "Identifier" }, c.ivory)
paint({ "Function", "Number", "Constant", "Operator", "Delimiter" }, c.soft_white)
paint({ "Boolean", "Special" }, c.pink)
paint({ "Type", "Structure", "Typedef" }, c.pink)
paint(
  { "Keyword", "Statement", "Conditional", "Repeat", "Exception", "StorageClass", "PreProc", "Include", "Define" },
  c.rose
)
paint({ "String", "Character" }, c.teal)
paint({ "Comment" }, c.comment, { italic = true })

-- Tree-sitter: important names stay bright; supporting syntax recedes.
paint(
  { "@variable", "@variable.parameter", "@variable.member", "@property", "@identifier", "@module", "@namespace" },
  c.ivory
)
paint({
  "@function.call",
  "@function.method.call",
  "@function.builtin",
  "@number",
  "@number.float",
  "@constant",
  "@operator",
  "@punctuation",
  "@punctuation.bracket",
  "@punctuation.delimiter",
  "@punctuation.special",
}, c.soft_white)
paint({
  "@type",
  "@type.builtin",
  "@type.definition",
  "@constructor",
  "@function",
  "@function.method",
  "@attribute",
  "@boolean",
  "@constant.builtin",
}, c.pink)
paint({
  "@keyword",
  "@keyword.function",
  "@keyword.return",
  "@keyword.conditional",
  "@keyword.repeat",
  "@keyword.exception",
  "@keyword.import",
  "@keyword.modifier",
  "@keyword.type",
  "@keyword.operator",
  "@keyword.directive",
  "@variable.builtin",
}, c.rose)
paint({ "@string", "@string.regexp", "@character" }, c.teal)
hi("@string.escape", { fg = c.bright_teal })

-- If supported by a language's parser, docstrings behave like comments.
paint({ "@comment", "@comment.documentation", "@string.documentation" }, c.comment, { italic = true })

-- LSP semantic tokens (clangd, LuaLS, basedpyright/pyright, etc.).
-- Use one consistent map rather than coloring *all* symbols pink.
for _, lang in ipairs({ "cpp", "c", "lua", "python", "javascript", "typescript" }) do
  paint({
    "@lsp.type.variable." .. lang,
    "@lsp.type.parameter." .. lang,
    "@lsp.type.property." .. lang,
    "@lsp.type.namespace." .. lang,
  }, c.ivory)

  paint({
    "@lsp.type.function." .. lang,
    "@lsp.type.method." .. lang,
    "@lsp.type.enumMember." .. lang,
    "@lsp.type.number." .. lang,
  }, c.soft_white)

  paint({
    "@lsp.type.class." .. lang,
    "@lsp.type.struct." .. lang,
    "@lsp.type.enum." .. lang,
    "@lsp.type.type." .. lang,
    "@lsp.type.typeParameter." .. lang,
    "@lsp.type.interface." .. lang,
    "@lsp.type.macro." .. lang,
    "@lsp.typemod.function.definition." .. lang,
    "@lsp.typemod.method.definition." .. lang,
    "@lsp.typemod.function.declaration." .. lang,
    "@lsp.typemod.method.declaration." .. lang,
  }, c.pink)

  paint({
    "@lsp.type.keyword." .. lang,
    "@lsp.type.modifier." .. lang,
  }, c.rose)

  hi("@lsp.type.comment." .. lang, { fg = c.comment, italic = true })
end

-- Diagnostics and Git. Strong rose is reserved for actionable signals.
paint({
  "DiagnosticError",
  "DiagnosticWarn",
  "DiagnosticVirtualTextError",
  "DiagnosticVirtualTextWarn",
  "DiagnosticSignError",
  "DiagnosticSignWarn",
}, c.bright_rose)
hi("DiagnosticInfo", { fg = c.bright_teal })
hi("DiagnosticHint", { fg = c.comment })
hi("GitSignsAdd", { fg = c.pink })
hi("GitSignsChange", { fg = c.teal })
hi("GitSignsDelete", { fg = c.bright_rose })

-- Common LazyVim floating UIs: transparent surfaces, visible selections.
paint({
  "TelescopeNormal",
  "TelescopePromptNormal",
  "TelescopeResultsNormal",
  "TelescopePreviewNormal",
  "SnacksPickerNormal",
  "WhichKeyNormal",
  "NeoTreeNormal",
  "NeoTreeNormalNC",
}, c.ivory, { bg = "NONE" })
paint({ "TelescopeBorder", "SnacksPickerBorder", "WhichKeyBorder" }, c.border, { bg = "NONE" })
hi("TelescopeSelection", { fg = c.pink, bg = c.charcoal })

-- Explorer / directory colors: remove bright blue folders
hi("Directory", { fg = c.soft_white })

paint({
  "NeoTreeDirectoryName",
  "NeoTreeFileName",
  "NvimTreeFolderName",
  "NvimTreeOpenedFolderName",
  "MiniFilesDirectory",
  "OilDir",
  "SnacksPickerDirectory",
  "netrwDir",
}, c.pink)

paint({
  "NeoTreeDirectoryIcon",
  "NvimTreeFolderIcon",
}, c.pink)

hi("NeoTreeRootName", { fg = c.rose, bold = true })
