local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'sainnhe/everforest' }

vim.g.everforest_background = 'medium'
vim.g.everforest_transparent_background = 2
vim.g.everforest_float_style = 'dim'

local function highlights()
  local config = vim.fn['everforest#get_configuration']()
  local palette = vim.fn['everforest#get_palette'](config.background, config.colors_override)
  -- Each entry holds the GUI color followed by its terminal index.
  local c = vim.tbl_map(function(color) return color[1] end, palette)

  local groups = {
    -- Windows
    LineNr = { fg = c.grey0 },
    LineNrAbove = { link = 'LineNr' },
    LineNrBelow = { link = 'LineNr' },
    CursorLineNr = { fg = c.yellow, bold = true },
    CursorLine = { bg = c.none },
    WinSeparator = { fg = c.bg3 },
    WinBar = { fg = c.green, bold = true },
    WinBarNC = { fg = c.grey2 },
    FloatBorder = { fg = c.grey0, bg = c.bg_dim },
    FloatTitle = { fg = c.green, bg = c.bg_dim, bold = true },

    -- Buffers
    MiniTablineCurrent = { fg = c.green, bold = true },
    MiniTablineVisible = { fg = c.blue },
    MiniTablineHidden = { fg = c.grey2 },
    MiniTablineFill = { link = 'MiniTablineHidden' },
    MiniTablineModifiedCurrent = { link = 'MiniTablineCurrent' },
    MiniTablineModifiedVisible = { link = 'MiniTablineVisible' },
    MiniTablineModifiedHidden = { link = 'MiniTablineHidden' },
    MiniTablineTabpagesection = { fg = c.purple },

    -- Statusline
    StatusLine = { fg = c.grey2 },
    StatusLineNC = { link = 'StatusLine' },
    StatusLineAccent = { fg = c.green, bold = true },
    StatusLineStar = { fg = c.yellow },
    MiniStatuslineModeNormal = { fg = c.green, bold = true },
    MiniStatuslineModeInsert = { fg = c.blue, bold = true },
    MiniStatuslineModeVisual = { fg = c.purple, bold = true },
    MiniStatuslineModeReplace = { fg = c.red, bold = true },
    MiniStatuslineModeCommand = { fg = c.orange, bold = true },
    MiniStatuslineModeOther = { link = 'MiniStatuslineModeNormal' },
    MiniStatuslineDevinfo = { fg = c.blue },
    MiniStatuslineFilename = { fg = c.fg },
    MiniStatuslineFileinfo = { fg = c.purple },

    -- File tree
    NeoTreeFloatNormal = { link = 'NormalFloat' },
    NeoTreeFloatBorder = { link = 'FloatBorder' },
    NeoTreeFloatTitle = { link = 'FloatTitle' },
    NeoTreeDirectoryName = { fg = c.fg },
    NeoTreeRootName = { fg = c.yellow, bold = true },
    NeoTreeDirectoryIcon = { fg = c.green },
    NeoTreeIndentMarker = { fg = c.bg5 },
    NeoTreeCursorLine = { fg = c.fg, bg = c.bg1, bold = true },
    NeoTreeWinSeparator = { link = 'WinSeparator' },
    NeoTreeGitUntracked = { fg = c.grey2 },
    NeoTreeGitModified = { fg = c.yellow },
    NeoTreeGitUnstaged = { link = 'NeoTreeGitModified' },

    -- Pickers and key hints
    TelescopeNormal = { link = 'NormalFloat' },
    TelescopePromptNormal = { link = 'TelescopeNormal' },
    TelescopeResultsNormal = { link = 'TelescopeNormal' },
    TelescopePreviewNormal = { link = 'TelescopeNormal' },
    TelescopeBorder = { link = 'FloatBorder' },
    TelescopeTitle = { link = 'FloatTitle' },
    TelescopeMatching = { fg = c.green, bold = true },
    TelescopeSelection = { fg = c.fg, bg = c.bg1, bold = true },
    TelescopeSelectionCaret = { fg = c.yellow, bg = c.bg1, bold = true },
    TelescopePromptPrefix = { fg = c.green },
    WhichKey = { fg = c.green },
    WhichKeyDesc = { fg = c.fg },
  }

  for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('FirmianaEverforest', {}),
  pattern = 'everforest',
  callback = highlights,
})

-- vim: ts=2 sts=2 sw=2 et
