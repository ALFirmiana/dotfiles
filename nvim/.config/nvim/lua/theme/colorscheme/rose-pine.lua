local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { { src = gh 'rose-pine/neovim', name = 'rose-pine' } }

local rose = require 'rose-pine'
local default_variant = 'moon'

rose.setup {
  variant = default_variant,
  styles = { transparency = true },
  highlight_groups = {
    -- Windows
    LineNr = { fg = 'muted' },
    LineNrAbove = { link = 'LineNr' },
    LineNrBelow = { link = 'LineNr' },
    CursorLineNr = { fg = 'gold', bold = true },
    CursorLine = { bg = 'none' },
    WinSeparator = { fg = 'highlight_high' },
    WinBar = { fg = 'rose', bg = 'none', bold = true },
    WinBarNC = { fg = 'subtle', inherit = false },
    NormalFloat = { fg = 'text', bg = 'surface' },
    FloatBorder = { fg = 'muted', bg = 'surface' },
    FloatTitle = { fg = 'rose', bg = 'surface', bold = true },
    Pmenu = { fg = 'text', bg = 'surface' },

    -- Buffers
    MiniTablineCurrent = { fg = 'rose', bg = 'none', bold = true },
    MiniTablineVisible = { fg = 'foam', bg = 'none' },
    MiniTablineHidden = { fg = 'subtle', bg = 'none' },
    MiniTablineFill = { link = 'MiniTablineHidden' },
    MiniTablineModifiedCurrent = { link = 'MiniTablineCurrent' },
    MiniTablineModifiedVisible = { link = 'MiniTablineVisible' },
    MiniTablineModifiedHidden = { link = 'MiniTablineHidden' },
    MiniTablineTabpagesection = { fg = 'iris', inherit = false },

    -- Statusline
    StatusLine = { fg = 'subtle', bg = 'none' },
    StatusLineNC = { link = 'StatusLine' },
    StatusLineAccent = { fg = 'rose', bold = true },
    StatusLineStar = { fg = 'gold' },
    MiniStatuslineModeNormal = { fg = 'rose', bg = 'none', bold = true },
    MiniStatuslineModeInsert = { fg = 'foam', bg = 'none', bold = true },
    MiniStatuslineModeVisual = { fg = 'iris', bg = 'none', bold = true },
    MiniStatuslineModeReplace = { fg = 'love', bg = 'none', bold = true },
    MiniStatuslineModeCommand = { fg = 'gold', bg = 'none', bold = true },
    MiniStatuslineModeOther = { link = 'MiniStatuslineModeNormal' },
    MiniStatuslineDevinfo = { fg = 'foam', bg = 'none' },
    MiniStatuslineFilename = { fg = 'text', bg = 'none' },
    MiniStatuslineFileinfo = { fg = 'iris', bg = 'none' },

    -- File tree
    NeoTreeFloatNormal = { link = 'NormalFloat' },
    NeoTreeFloatBorder = { link = 'FloatBorder' },
    NeoTreeFloatTitle = { link = 'FloatTitle' },
    NeoTreeDirectoryName = { fg = 'text' },
    NeoTreeRootName = { fg = 'gold', bold = true },
    NeoTreeDirectoryIcon = { fg = 'rose' },
    NeoTreeIndentMarker = { fg = 'highlight_high' },
    NeoTreeCursorLine = { fg = 'text', bg = 'overlay', bold = true },
    NeoTreeWinSeparator = { link = 'WinSeparator' },
    NeoTreeGitUntracked = { fg = 'subtle' },
    NeoTreeGitModified = { fg = 'gold' },
    NeoTreeGitUnstaged = { link = 'NeoTreeGitModified' },

    -- Pickers and key hints
    TelescopeNormal = { link = 'NormalFloat' },
    TelescopePromptNormal = { link = 'TelescopeNormal' },
    TelescopeResultsNormal = { link = 'TelescopeNormal' },
    TelescopePreviewNormal = { link = 'TelescopeNormal' },
    TelescopeBorder = { link = 'FloatBorder' },
    TelescopeTitle = { link = 'FloatTitle' },
    TelescopeMatching = { fg = 'rose', bold = true },
    TelescopeSelection = { fg = 'text', bg = 'overlay', bold = true },
    TelescopeSelectionCaret = { fg = 'gold', bg = 'overlay', bold = true },
    TelescopePromptPrefix = { fg = 'rose' },
    WhichKeyNormal = { link = 'NormalFloat' },
    WhichKey = { fg = 'rose' },
    WhichKeyDesc = { fg = 'text' },
  },
}

-- The bare name otherwise reuses the last variant previewed in Telescope.
vim.api.nvim_create_autocmd('ColorSchemePre', {
  group = vim.api.nvim_create_augroup('FirmianaRosePine', {}),
  pattern = 'rose-pine',
  callback = function() rose.setup { variant = default_variant } end,
})

-- vim: ts=2 sts=2 sw=2 et
