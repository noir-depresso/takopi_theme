vim.cmd("highlight clear")
vim.g.colors_name = "clu-black"
vim.o.termguicolors = true

local c = {
  bg = "#101010",
  bg_alt = "#242021",
  fg = "#E8E0DA",
  muted = "#A9A09D",
  red = "#C96D78",
  pink = "#D68C9A",
  orange = "#C9A58D",
  yellow = "#DBC49F",
  gray = "#B3A09B",
  border = "#494043",
  string = "#DBC49F",
  type = "#C4BEA5",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

hi("Normal", { fg = c.fg, bg = "NONE" })
hi("NormalNC", { fg = c.fg, bg = "NONE" })
hi("NormalFloat", { fg = c.fg, bg = "NONE" })

hi("Comment", { fg = c.muted, italic = true })
hi("String", { fg = c.string })
hi("Number", { fg = c.yellow })
hi("Boolean", { fg = c.yellow })
hi("Constant", { fg = c.orange })
hi("Function", { fg = c.pink })
hi("Identifier", { fg = c.fg })
hi("Keyword", { fg = c.red })
hi("Statement", { fg = c.red })
hi("Type", { fg = c.type })
hi("Operator", { fg = c.gray })
hi("PreProc", { fg = c.red })
hi("Special", { fg = c.pink })

hi("@keyword", { fg = c.red })
hi("@function", { fg = c.pink })
hi("@function.call", { fg = c.pink })
hi("@string", { fg = c.string })
hi("@type", { fg = c.type })
hi("@variable", { fg = c.fg })
hi("@comment", { fg = c.muted, italic = true })

hi("CursorLine", { bg = c.bg_alt })
hi("LineNr", { fg = c.muted })
hi("CursorLineNr", { fg = c.pink, bold = true })
hi("Visual", { bg = "#493039" })
hi("Search", { fg = c.bg, bg = c.yellow })
hi("Pmenu", { fg = c.fg, bg = c.bg_alt })
hi("PmenuSel", { fg = c.bg, bg = c.pink })
hi("StatusLine", { fg = c.fg, bg = c.bg_alt })
hi("WinSeparator", { fg = c.border })
hi("SignColumn", { bg = c.bg })

hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.yellow })
hi("StatusLine", { fg = c.fg, bg = "NONE" })
hi("SignColumn", { bg = "NONE" })
hi("EndOfBuffer", { bg = "NONE" })
hi("DiagnosticInfo", { fg = c.gray })
hi("DiagnosticHint", { fg = c.muted })

-- C++ declarations
hi("@keyword.modifier", { fg = c.red })
hi("@keyword.type", { fg = c.red })
hi("@type", { fg = "#B4A9B9" })
hi("@type.builtin", { fg = "#B4A9B9" })

-- Functions and methods
hi("@function", { fg = "#E0A5B2" })
hi("@function.call", { fg = "#E0A5B2" })
hi("@function.method", { fg = "#E0A5B2" })
hi("@function.method.call", { fg = "#E0A5B2" })

-- LSP semantic highlighting
hi("@lsp.type.function.cpp", { fg = "#E0A5B2" })
hi("@lsp.type.method.cpp", { fg = "#E0A5B2" })
hi("@lsp.type.type.cpp", { fg = "#B4A9B9" })
hi("@lsp.type.class.cpp", { fg = "#B4A9B9" })

-- Comments
hi("Comment", { fg = "#898185", italic = true })
hi("@comment", { fg = "#898185", italic = true })
