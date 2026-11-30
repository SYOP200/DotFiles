local M = {}

M.palette = require("espresso.palette")

function M.is_transparent()
  return vim.g.espresso_transparent ~= false
end

function M.toggle_transparency()
  vim.g.espresso_transparent = not M.is_transparent()
  vim.cmd.colorscheme("espresso")
end

function M.load()
  local c = M.palette
  local bg = M.is_transparent() and "NONE" or c.bg -- editor surface
  local float = c.bg                               -- popups are always solid black

  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "espresso"

  local groups = {
    -- editor
    Normal = { fg = c.fg, bg = bg },
    NormalNC = { fg = c.fg, bg = bg },
    NormalFloat = { fg = c.fg, bg = float },
    FloatBorder = { fg = c.blue_dim, bg = float },
    FloatTitle = { fg = c.blue, bg = float, bold = true },
    Cursor = { fg = c.bg, bg = c.blue },
    lCursor = { link = "Cursor" },
    TermCursor = { link = "Cursor" },
    CursorLine = { bg = c.bg_hl },
    CursorColumn = { bg = c.bg_hl },
    ColorColumn = { bg = c.bg_hl },
    CursorLineNr = { fg = c.yellow, bold = true },
    LineNr = { fg = c.line_nr },
    SignColumn = { fg = c.gray, bg = bg },
    FoldColumn = { fg = c.gray, bg = bg },
    Folded = { fg = c.comment, bg = c.bg_hl },
    EndOfBuffer = { fg = c.bg },
    NonText = { fg = "#2a2a2a" },
    Whitespace = { fg = "#2a2a2a" },
    SpecialKey = { fg = "#2a2a2a" },
    Conceal = { fg = c.gray },
    WinSeparator = { fg = c.border, bg = bg },
    VertSplit = { link = "WinSeparator" },
    MsgArea = { fg = c.fg, bg = bg },
    MsgSeparator = { fg = c.border },
    Visual = { bg = c.bg_vis },
    VisualNOS = { bg = c.bg_vis },
    Search = { fg = c.fg, bg = "#4a3f1c" },
    IncSearch = { fg = c.bg, bg = c.yellow },
    CurSearch = { fg = c.bg, bg = c.yellow },
    Substitute = { fg = c.bg, bg = c.red },
    MatchParen = { fg = c.orange, bold = true, underline = true },
    Directory = { fg = c.blue },
    Title = { fg = c.blue, bold = true },
    ErrorMsg = { fg = c.red, bold = true },
    WarningMsg = { fg = c.yellow },
    ModeMsg = { fg = c.green, bold = true },
    MoreMsg = { fg = c.green },
    Question = { fg = c.green },
    WildMenu = { bg = c.bg_sel },
    QuickFixLine = { bg = c.bg_sel, bold = true },

    -- statusline / tabline
    StatusLine = { fg = c.fg_dim, bg = "NONE" },
    StatusLineNC = { fg = c.gray, bg = "NONE" },
    TabLine = { fg = c.gray, bg = "NONE" },
    TabLineFill = { bg = "NONE" },
    TabLineSel = { fg = c.blue, bg = c.bg_hl, bold = true },
    WinBar = { fg = c.fg_dim, bg = "NONE" },
    WinBarNC = { fg = c.gray, bg = "NONE" },

    -- popup menu
    Pmenu = { fg = c.fg, bg = float },
    PmenuSel = { fg = c.fg, bg = c.bg_sel, bold = true },
    PmenuSbar = { bg = c.bg_hl },
    PmenuThumb = { bg = c.border },
    PmenuKind = { fg = c.purple },
    PmenuExtra = { fg = c.gray },

    -- diff
    DiffAdd = { bg = "#0f2a14" },
    DiffChange = { bg = "#101f33" },
    DiffDelete = { fg = c.red, bg = "#331414" },
    DiffText = { bg = "#1e3a5c" },
    Added = { fg = c.green },
    Changed = { fg = c.blue },
    Removed = { fg = c.red },

    -- diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.cyan },
    DiagnosticOk = { fg = c.green },
    DiagnosticVirtualTextError = { fg = c.red, bg = "NONE" },
    DiagnosticVirtualTextWarn = { fg = c.yellow, bg = "NONE" },
    DiagnosticVirtualTextInfo = { fg = c.blue, bg = "NONE" },
    DiagnosticVirtualTextHint = { fg = c.cyan, bg = "NONE" },
    DiagnosticUnderlineError = { undercurl = true, sp = c.red },
    DiagnosticUnderlineWarn = { undercurl = true, sp = c.yellow },
    DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue },
    DiagnosticUnderlineHint = { undercurl = true, sp = c.cyan },
    DiagnosticUnnecessary = { fg = c.gray },
    LspReferenceText = { bg = c.bg_vis },
    LspReferenceRead = { bg = c.bg_vis },
    LspReferenceWrite = { bg = c.bg_vis, underline = true },
    LspInlayHint = { fg = c.comment, italic = true },
    LspSignatureActiveParameter = { fg = c.orange, bold = true },

    -- syntax
    Comment = { fg = c.comment, italic = true },
    Constant = { fg = c.orange },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { fg = c.orange },
    Identifier = { fg = c.fg },
    Function = { fg = c.blue },
    Statement = { fg = c.purple },
    Conditional = { fg = c.purple },
    Repeat = { fg = c.purple },
    Label = { fg = c.purple },
    Operator = { fg = c.cyan },
    Keyword = { fg = c.purple },
    Exception = { fg = c.purple },
    PreProc = { fg = c.red },
    Include = { fg = c.purple },
    Define = { fg = c.purple },
    Macro = { fg = c.red },
    Type = { fg = c.yellow },
    StorageClass = { fg = c.purple },
    Structure = { fg = c.yellow },
    Typedef = { fg = c.yellow },
    Special = { fg = c.red },
    SpecialChar = { fg = c.orange },
    Delimiter = { fg = "#8b93a1" },
    SpecialComment = { fg = c.comment, bold = true },
    Debug = { fg = c.red },
    Underlined = { underline = true },
    Error = { fg = c.red },
    Todo = { fg = c.bg, bg = c.yellow, bold = true },

    -- treesitter
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.red, italic = true },
    ["@variable.parameter"] = { fg = c.orange, italic = true },
    ["@variable.member"] = { fg = c.cyan },
    ["@property"] = { fg = c.cyan },
    ["@field"] = { fg = c.cyan },
    ["@constant"] = { fg = c.orange },
    ["@constant.builtin"] = { fg = c.orange, italic = true },
    ["@module"] = { fg = c.fg_dim },
    ["@string"] = { link = "String" },
    ["@string.escape"] = { fg = c.cyan },
    ["@string.regexp"] = { fg = c.cyan },
    ["@number"] = { link = "Number" },
    ["@boolean"] = { link = "Boolean" },
    ["@function"] = { fg = c.blue },
    ["@function.call"] = { fg = c.blue },
    ["@function.builtin"] = { fg = c.blue_bright, italic = true },
    ["@function.method"] = { fg = c.blue },
    ["@function.method.call"] = { fg = c.blue },
    ["@constructor"] = { fg = c.yellow },
    ["@keyword"] = { fg = c.purple },
    ["@keyword.function"] = { fg = c.purple, italic = true },
    ["@keyword.return"] = { fg = c.purple, italic = true },
    ["@keyword.operator"] = { fg = c.purple },
    ["@operator"] = { fg = c.cyan },
    ["@type"] = { fg = c.yellow },
    ["@type.builtin"] = { fg = c.yellow, italic = true },
    ["@attribute"] = { fg = c.orange },
    ["@tag"] = { fg = c.red },
    ["@tag.attribute"] = { fg = c.yellow },
    ["@tag.delimiter"] = { fg = c.gray },
    ["@punctuation.delimiter"] = { fg = "#8b93a1" },
    ["@punctuation.bracket"] = { fg = "#8b93a1" },
    ["@comment"] = { link = "Comment" },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.error"] = { fg = c.red, bold = true },
    ["@comment.warning"] = { fg = c.yellow, bold = true },
    ["@comment.note"] = { fg = c.blue, bold = true },
    ["@markup.heading"] = { fg = c.blue, bold = true },
    ["@markup.raw"] = { fg = c.green },
    ["@markup.link"] = { fg = c.cyan },
    ["@markup.link.url"] = { fg = c.cyan, underline = true },
    ["@markup.list"] = { fg = c.red },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },

    -- telescope
    TelescopeNormal = { fg = c.fg, bg = float },
    TelescopeBorder = { fg = c.blue_dim, bg = float },
    TelescopePromptNormal = { fg = c.fg, bg = c.bg_hl },
    TelescopePromptBorder = { fg = c.blue_dim, bg = c.bg_hl },
    TelescopePromptTitle = { fg = c.bg, bg = c.blue, bold = true },
    TelescopePromptPrefix = { fg = c.blue },
    TelescopePreviewTitle = { fg = c.bg, bg = c.green, bold = true },
    TelescopeResultsTitle = { fg = c.bg, bg = c.purple, bold = true },
    TelescopeSelection = { fg = c.fg, bg = c.bg_sel },
    TelescopeSelectionCaret = { fg = c.blue, bg = c.bg_sel },
    TelescopeMatching = { fg = c.yellow, bold = true },

    -- nvim-tree
    NvimTreeNormal = { fg = c.fg, bg = bg },
    NvimTreeNormalNC = { fg = c.fg, bg = bg },
    NvimTreeEndOfBuffer = { fg = c.bg },
    NvimTreeWinSeparator = { fg = c.border, bg = bg },
    NvimTreeRootFolder = { fg = c.red, bold = true },
    NvimTreeFolderName = { fg = c.blue },
    NvimTreeOpenedFolderName = { fg = c.blue, bold = true },
    NvimTreeEmptyFolderName = { fg = c.gray },
    NvimTreeIndentMarker = { fg = c.border },
    NvimTreeSpecialFile = { fg = c.yellow },
    NvimTreeGitDirty = { fg = c.yellow },
    NvimTreeGitNew = { fg = c.green },
    NvimTreeGitDeleted = { fg = c.red },

    -- gitsigns
    GitSignsAdd = { fg = c.green },
    GitSignsChange = { fg = c.blue },
    GitSignsDelete = { fg = c.red },

    -- indent guides
    IblIndent = { fg = "#1a1a1a" },
    IblScope = { fg = c.blue_dim },

    -- which-key
    WhichKey = { fg = c.purple },
    WhichKeyDesc = { fg = c.fg },
    WhichKeyGroup = { fg = c.blue },
    WhichKeySeparator = { fg = c.gray },
    WhichKeyNormal = { link = "NormalFloat" },
    WhichKeyBorder = { link = "FloatBorder" },

    -- blink.cmp
    BlinkCmpMenu = { fg = c.fg, bg = float },
    BlinkCmpMenuBorder = { fg = c.blue_dim, bg = float },
    BlinkCmpMenuSelection = { bg = c.bg_sel, bold = true },
    BlinkCmpLabelMatch = { fg = c.blue, bold = true },
    BlinkCmpLabelDetail = { fg = c.gray },
    BlinkCmpDoc = { fg = c.fg, bg = float },
    BlinkCmpDocBorder = { fg = c.blue_dim, bg = float },
    BlinkCmpSignatureHelp = { fg = c.fg, bg = float },
    BlinkCmpSignatureHelpBorder = { fg = c.blue_dim, bg = float },

    -- dashboard
    AlphaButtons = { fg = c.fg },
    AlphaShortcut = { fg = c.yellow },
    AlphaFooter = { fg = c.gray, italic = true },
  }

  for i, color in ipairs(c.gradient) do
    groups["EspressoDash" .. i] = { fg = color, bold = true }
  end

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end

  -- terminal palette
  local term = {
    c.bg_hl, c.red, c.green, c.yellow, c.blue, c.purple, c.cyan, c.fg_dim,
    c.gray, c.red, c.green, c.orange, c.blue_bright, c.purple, c.cyan, c.fg,
  }
  for i, color in ipairs(term) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
