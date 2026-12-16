-- Merino Dark, generated from Rex. Save as colors/merino.lua, then `:colorscheme merino`.
-- Backgrounds are left unset on Normal/Float groups so the terminal's transparency shows through.
vim.cmd.highlight("clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd.syntax("reset")
end
vim.g.colors_name = "merino"
vim.o.termguicolors = true
vim.o.background = "dark"

-- Palette: Rex's Merino Dark colors plus a few derived tints (bg_hl, diff_*) for subtle backgrounds
local c = {
  bg = "#0d1117",
  bg_hl = "#161a20",
  bg_sel = "#2e3135",
  border = "#2e3135",
  border_strong = "#424549",
  fg = "#e6edf3",
  fg_dark = "#b1bac4",
  comment = "#6e7681",
  accent = "#2f81f7",
  sel_bg = "#e6edf3",
  sel_fg = "#0d1117",
  cursor_line = "#1d2127",
  pmenu_sel = "#1b3e71",
  search_bg = "#483a1a",
  blue = "#58a6ff",
  blue_light = "#79c0ff",
  cyan = "#39c5cf",
  green = "#3fb950",
  yellow = "#d29922",
  yellow_light = "#e3b341",
  red = "#ff7b72",
  purple = "#bc8cff",
  purple_light = "#d2a8ff",
  diff_add = "#14291f",
  diff_change = "#0f1824",
  diff_delete = "#2f2024",
  diff_text = "#1b3e71",
}

---Set every highlight group in the table via `nvim_set_hl`.
---@param groups table<string, vim.api.keyset.highlight> Group name to highlight definition
local function hl(groups)
  for name, opts in pairs(groups) do
    vim.api.nvim_set_hl(0, name, opts)
  end
end

hl({
  -- Editor (transparent background, like the previous theme)
  Normal = { fg = c.fg },
  NormalNC = { fg = c.fg },
  NormalFloat = { fg = c.fg },
  FloatBorder = { fg = c.border_strong },
  FloatTitle = { fg = c.blue, bold = true },
  Cursor = { fg = c.bg, bg = c.accent },
  lCursor = { link = "Cursor" },
  CursorIM = { link = "Cursor" },
  TermCursor = { link = "Cursor" },
  CursorLine = { bg = c.cursor_line },
  CursorColumn = { bg = c.bg_hl },
  ColorColumn = { bg = c.bg_hl },
  CursorLineNr = { fg = c.fg_dark, bold = true },
  LineNr = { fg = c.comment },
  SignColumn = { fg = c.comment },
  FoldColumn = { fg = c.comment },
  Folded = { fg = c.blue, bg = c.bg_sel },
  VertSplit = { fg = c.border },
  WinSeparator = { fg = c.border, bold = true },
  StatusLine = { fg = c.fg_dark },
  StatusLineNC = { fg = c.comment },
  TabLine = { fg = c.fg_dark, bg = c.bg_hl },
  TabLineFill = { bg = c.bg },
  TabLineSel = { fg = c.bg, bg = c.blue },
  WinBar = { fg = c.fg_dark },
  WinBarNC = { fg = c.comment },
  Pmenu = { fg = c.fg, bg = c.bg_hl },
  PmenuSel = { bg = c.pmenu_sel },
  PmenuSbar = { bg = c.bg_sel },
  PmenuThumb = { bg = c.border_strong },
  Visual = { fg = c.sel_fg, bg = c.sel_bg }, -- inverted block, matches Rex's terminal selection
  -- Snacks pickers link their selected row to Visual, which would be an unreadable white bar
  SnacksPickerListCursorLine = { bg = c.bg_sel },
  VisualNOS = { link = "Visual" },
  Search = { fg = c.fg, bg = c.search_bg },
  IncSearch = { fg = c.bg, bg = c.yellow_light },
  CurSearch = { link = "IncSearch" },
  Substitute = { fg = c.bg, bg = c.red },
  MatchParen = { fg = c.yellow_light, bold = true },
  NonText = { fg = c.border_strong },
  Whitespace = { fg = c.border },
  SpecialKey = { fg = c.border_strong },
  EndOfBuffer = { fg = c.bg },
  Conceal = { fg = c.comment },
  Directory = { fg = c.blue },
  Title = { fg = c.blue, bold = true },
  ErrorMsg = { fg = c.red },
  WarningMsg = { fg = c.yellow },
  MoreMsg = { fg = c.green },
  ModeMsg = { fg = c.fg_dark, bold = true },
  Question = { fg = c.blue },
  WildMenu = { bg = c.bg_sel },
  QuickFixLine = { bg = c.bg_sel, bold = true },
  SpellBad = { sp = c.red, undercurl = true },
  SpellCap = { sp = c.yellow, undercurl = true },
  SpellLocal = { sp = c.cyan, undercurl = true },
  SpellRare = { sp = c.purple, undercurl = true },

  -- Syntax
  Comment = { fg = c.comment, italic = true },
  Constant = { fg = c.yellow_light },
  String = { fg = c.green },
  Character = { fg = c.green },
  Number = { fg = c.yellow_light },
  Boolean = { fg = c.yellow_light },
  Float = { fg = c.yellow_light },
  Identifier = { fg = c.fg },
  Function = { fg = c.blue },
  Statement = { fg = c.purple, italic = true },
  Conditional = { fg = c.purple, italic = true },
  Repeat = { fg = c.purple, italic = true },
  Label = { fg = c.red },
  Operator = { fg = c.red },
  Keyword = { fg = c.purple, italic = true },
  Exception = { fg = c.purple, italic = true },
  PreProc = { fg = c.red },
  Include = { fg = c.purple, italic = true },
  Define = { fg = c.red },
  Macro = { fg = c.purple_light },
  PreCondit = { fg = c.red },
  Type = { fg = c.yellow_light },
  StorageClass = { fg = c.red },
  Structure = { fg = c.yellow_light },
  Typedef = { fg = c.yellow_light },
  Special = { fg = c.blue_light },
  SpecialChar = { fg = c.cyan },
  Tag = { fg = c.green },
  Delimiter = { fg = c.fg_dark },
  SpecialComment = { fg = c.comment },
  Debug = { fg = c.yellow },
  Underlined = { underline = true },
  Bold = { bold = true },
  Italic = { italic = true },
  Error = { fg = c.red },
  Todo = { fg = c.bg, bg = c.yellow },

  -- Treesitter
  ["@variable"] = { fg = c.fg },
  ["@variable.builtin"] = { fg = c.red },
  ["@variable.parameter"] = { fg = c.yellow_light, italic = true },
  ["@variable.member"] = { fg = c.blue_light },
  ["@constant"] = { fg = c.yellow_light },
  ["@constant.builtin"] = { fg = c.yellow_light },
  ["@module"] = { fg = c.fg },
  ["@string"] = { fg = c.green },
  ["@string.escape"] = { fg = c.cyan },
  ["@string.regexp"] = { fg = c.cyan },
  ["@string.special.url"] = { fg = c.blue, underline = true },
  ["@type"] = { fg = c.yellow_light },
  ["@type.builtin"] = { fg = c.yellow_light },
  ["@attribute"] = { fg = c.purple_light },
  ["@property"] = { fg = c.blue },
  ["@function"] = { fg = c.blue },
  ["@function.builtin"] = { fg = c.blue },
  ["@function.call"] = { fg = c.blue },
  ["@function.method"] = { fg = c.blue },
  ["@constructor"] = { fg = c.yellow_light },
  ["@operator"] = { fg = c.red },
  ["@keyword"] = { fg = c.purple, italic = true },
  ["@keyword.conditional"] = { fg = c.purple, italic = true },
  ["@keyword.repeat"] = { fg = c.purple, italic = true },
  ["@keyword.return"] = { fg = c.purple, italic = true },
  ["@keyword.operator"] = { fg = c.purple, italic = true },
  ["@keyword.import"] = { fg = c.purple, italic = true },
  ["@keyword.export"] = { fg = c.purple, italic = true },
  ["@keyword.function"] = { fg = c.purple, italic = true },
  ["@keyword.modifier"] = { fg = c.purple, italic = true },
  ["@keyword.type"] = { fg = c.purple, italic = true },
  ["@punctuation"] = { fg = c.fg_dark },
  ["@comment"] = { link = "Comment" },
  ["@tag"] = { fg = c.green },
  ["@tag.attribute"] = { fg = c.blue_light },
  ["@tag.delimiter"] = { fg = c.fg_dark },
  ["@markup.heading"] = { fg = c.blue, bold = true },
  ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.link.url"] = { fg = c.blue, underline = true },
  ["@markup.raw"] = { fg = c.blue_light },
  ["@number"] = { fg = c.yellow_light },
  ["@boolean"] = { fg = c.yellow_light },
  ["@markup.list"] = { fg = c.yellow_light },

  -- Diagnostics
  DiagnosticError = { fg = c.red },
  DiagnosticWarn = { fg = c.yellow },
  DiagnosticInfo = { fg = c.blue },
  DiagnosticHint = { fg = c.cyan },
  DiagnosticOk = { fg = c.green },
  DiagnosticVirtualTextError = { fg = c.red, italic = true },
  DiagnosticVirtualTextWarn = { fg = c.yellow, italic = true },
  DiagnosticVirtualTextInfo = { fg = c.blue, italic = true },
  DiagnosticVirtualTextHint = { fg = c.cyan, italic = true },
  DiagnosticUnderlineError = { sp = c.red, undercurl = true },
  DiagnosticUnderlineWarn = { sp = c.yellow, undercurl = true },
  DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
  DiagnosticUnderlineHint = { sp = c.cyan, undercurl = true },
  LspInlayHint = { fg = c.comment, italic = true },
  LspReferenceText = { bg = c.bg_sel },
  LspReferenceRead = { bg = c.bg_sel },
  LspReferenceWrite = { bg = c.bg_sel },

  -- Diff / git
  DiffAdd = { bg = c.diff_add },
  DiffChange = { bg = c.diff_change },
  DiffDelete = { bg = c.diff_delete },
  DiffText = { bg = c.diff_text },
  Added = { fg = c.green },
  Changed = { fg = c.blue },
  Removed = { fg = c.red },
  GitSignsAdd = { fg = c.green },
  GitSignsChange = { fg = c.blue },
  GitSignsDelete = { fg = c.red },

  -- Plugins
  BlinkCmpMenu = { link = "Pmenu" },
  BlinkCmpMenuSelection = { link = "PmenuSel" },
  BlinkCmpMenuBorder = { link = "FloatBorder" },
  BlinkCmpDocBorder = { link = "FloatBorder" },
  IlluminatedWordText = { bg = c.bg_sel },
  IlluminatedWordRead = { bg = c.bg_sel },
  IlluminatedWordWrite = { bg = c.bg_sel },
  IblIndent = { fg = c.border },
  IblScope = { fg = c.border_strong },
  RainbowDelimiterRed = { fg = c.red },
  RainbowDelimiterYellow = { fg = c.yellow_light },
  RainbowDelimiterBlue = { fg = c.blue },
  RainbowDelimiterOrange = { fg = c.yellow },
  RainbowDelimiterGreen = { fg = c.green },
  RainbowDelimiterViolet = { fg = c.purple },
  RainbowDelimiterCyan = { fg = c.cyan },
  SnacksPickerDir = { fg = c.comment },
  SnacksIndent = { fg = c.border },
  SnacksIndentScope = { fg = c.border_strong },
  NoiceCmdlinePopupBorder = { fg = c.blue },
  TroubleNormal = { fg = c.fg },
  ExtraWhitespace = { bg = c.diff_delete },
})

-- Terminal ANSI palette (Rex ANSI 0-15) for :terminal buffers
vim.g.terminal_color_0 = "#484f58"
vim.g.terminal_color_1 = "#ff7b72"
vim.g.terminal_color_2 = "#3fb950"
vim.g.terminal_color_3 = "#d29922"
vim.g.terminal_color_4 = "#58a6ff"
vim.g.terminal_color_5 = "#bc8cff"
vim.g.terminal_color_6 = "#39c5cf"
vim.g.terminal_color_7 = "#b1bac4"
vim.g.terminal_color_8 = "#6e7681"
vim.g.terminal_color_9 = "#ffa198"
vim.g.terminal_color_10 = "#56d364"
vim.g.terminal_color_11 = "#e3b341"
vim.g.terminal_color_12 = "#79c0ff"
vim.g.terminal_color_13 = "#d2a8ff"
vim.g.terminal_color_14 = "#56d4dd"
vim.g.terminal_color_15 = "#ffffff"
