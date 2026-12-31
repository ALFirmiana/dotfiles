local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/tokyonight.nvim' }

require('tokyonight').setup {
  style = 'moon',
  transparent = true,
  styles = { sidebars = 'transparent', floats = 'dark' },
  on_highlights = function(hl, c)
    -- Windows
    hl.LineNr = { fg = c.dark5 }
    hl.LineNrAbove = { link = 'LineNr' }
    hl.LineNrBelow = { link = 'LineNr' }
    hl.CursorLineNr = { fg = c.orange, bold = true }
    hl.CursorLine = { bg = c.none }
    hl.WinSeparator = { fg = c.fg_gutter }
    hl.WinBar = { fg = c.cyan, bold = true }
    hl.WinBarNC = { fg = c.fg_dark }
    hl.FloatBorder = { fg = c.dark5, bg = c.bg_float }
    hl.FloatTitle = { fg = c.cyan, bg = c.bg_float, bold = true }

    -- Buffers
    hl.MiniTablineCurrent = { fg = c.cyan, bold = true }
    hl.MiniTablineVisible = { fg = c.blue }
    hl.MiniTablineHidden = { fg = c.fg_dark }
    hl.MiniTablineFill = { link = 'MiniTablineHidden' }
    hl.MiniTablineModifiedCurrent = { link = 'MiniTablineCurrent' }
    hl.MiniTablineModifiedVisible = { link = 'MiniTablineVisible' }
    hl.MiniTablineModifiedHidden = { link = 'MiniTablineHidden' }
    hl.MiniTablineTabpagesection = { fg = c.magenta }

    -- Statusline
    hl.StatusLine = { fg = c.fg_dark }
    hl.StatusLineNC = { link = 'StatusLine' }
    hl.StatusLineAccent = { fg = c.cyan, bold = true }
    hl.StatusLineStar = { fg = c.orange }
    hl.MiniStatuslineModeNormal = { fg = c.cyan, bold = true }
    hl.MiniStatuslineModeInsert = { fg = c.green1, bold = true }
    hl.MiniStatuslineModeVisual = { fg = c.magenta, bold = true }
    hl.MiniStatuslineModeReplace = { fg = c.red, bold = true }
    hl.MiniStatuslineModeCommand = { fg = c.yellow, bold = true }
    hl.MiniStatuslineModeOther = { link = 'MiniStatuslineModeNormal' }
    hl.MiniStatuslineDevinfo = { fg = c.blue }
    hl.MiniStatuslineFilename = { fg = c.fg }
    hl.MiniStatuslineFileinfo = { fg = c.magenta }

    -- File tree
    hl.NeoTreeFloatNormal = { link = 'NormalFloat' }
    hl.NeoTreeFloatBorder = { link = 'FloatBorder' }
    hl.NeoTreeFloatTitle = { link = 'FloatTitle' }
    hl.NeoTreeDirectoryName = { fg = c.fg }
    hl.NeoTreeRootName = { fg = c.orange, bold = true }
    hl.NeoTreeDirectoryIcon = { fg = c.cyan }
    hl.NeoTreeIndentMarker = { fg = c.dark3 }
    hl.NeoTreeCursorLine = { fg = c.fg, bg = c.bg_highlight, bold = true }
    hl.NeoTreeWinSeparator = { link = 'WinSeparator' }
    hl.NeoTreeGitUntracked = { fg = c.fg_dark }
    hl.NeoTreeGitModified = { fg = c.orange }
    hl.NeoTreeGitUnstaged = { link = 'NeoTreeGitModified' }

    -- Pickers and key hints
    hl.TelescopePromptNormal = { link = 'TelescopeNormal' }
    hl.TelescopeResultsNormal = { link = 'TelescopeNormal' }
    hl.TelescopePreviewNormal = { link = 'TelescopeNormal' }
    hl.TelescopeBorder = { link = 'FloatBorder' }
    hl.TelescopeTitle = { link = 'FloatTitle' }
    hl.TelescopePromptBorder = { link = 'FloatBorder' }
    hl.TelescopePromptTitle = { link = 'TelescopeTitle' }
    hl.TelescopeMatching = { fg = c.cyan, bold = true }
    hl.TelescopeSelection = { fg = c.fg, bg = c.bg_highlight, bold = true }
    hl.TelescopeSelectionCaret = { fg = c.orange, bg = c.bg_highlight, bold = true }
    hl.TelescopePromptPrefix = { fg = c.cyan }
    hl.WhichKeyNormal = { link = 'NormalFloat' }
    hl.WhichKey = { fg = c.cyan }
    hl.WhichKeyDesc = { fg = c.fg }
  end,
}

-- vim: ts=2 sts=2 sw=2 et
