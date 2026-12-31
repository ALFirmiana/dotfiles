local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'rebelot/kanagawa.nvim' }

require('kanagawa').setup {
  transparent = true,
  colors = { theme = { all = { ui = { bg_gutter = 'none' } } } },
  overrides = function(colors)
    local ui, syn = colors.theme.ui, colors.theme.syn
    return {
      -- Windows
      LineNr = { fg = syn.comment },
      LineNrAbove = { link = 'LineNr' },
      LineNrBelow = { link = 'LineNr' },
      CursorLineNr = { fg = syn.identifier, bold = true },
      CursorLine = { bg = 'none' },
      WinSeparator = { fg = ui.bg_p2 },
      WinBar = { fg = syn.special1, bold = true },
      WinBarNC = { fg = ui.special },
      FloatBorder = { fg = ui.special, bg = ui.float.bg },
      FloatTitle = { fg = syn.special1, bg = ui.float.bg, bold = true },

      -- Buffers
      TabLineFill = { bg = 'none' },
      MiniTablineCurrent = { fg = syn.special1, bg = 'none', bold = true },
      MiniTablineVisible = { fg = syn.type, bg = 'none', bold = false },
      MiniTablineHidden = { fg = ui.special, bg = 'none' },
      MiniTablineFill = { link = 'MiniTablineHidden' },
      MiniTablineModifiedCurrent = { link = 'MiniTablineCurrent' },
      MiniTablineModifiedVisible = { link = 'MiniTablineVisible' },
      MiniTablineModifiedHidden = { link = 'MiniTablineHidden' },
      MiniTablineTabpagesection = { fg = syn.number, bg = 'none' },

      -- Statusline
      StatusLine = { fg = ui.special, bg = 'none' },
      StatusLineNC = { link = 'StatusLine' },
      StatusLineAccent = { fg = syn.special1, bold = true },
      StatusLineStar = { fg = syn.identifier },
      MiniStatuslineModeNormal = { fg = syn.special1, bg = 'none', bold = true },
      MiniStatuslineModeInsert = { fg = syn.string, bg = 'none', bold = true },
      MiniStatuslineModeVisual = { fg = syn.number, bg = 'none', bold = true },
      MiniStatuslineModeReplace = { fg = syn.special2, bg = 'none', bold = true },
      MiniStatuslineModeCommand = { fg = syn.identifier, bg = 'none', bold = true },
      MiniStatuslineModeOther = { link = 'MiniStatuslineModeNormal' },
      MiniStatuslineDevinfo = { fg = syn.type, bg = 'none' },
      MiniStatuslineFilename = { fg = ui.fg, bg = 'none' },
      MiniStatuslineFileinfo = { fg = syn.number, bg = 'none' },

      -- File tree
      NeoTreeFloatNormal = { link = 'NormalFloat' },
      NeoTreeFloatBorder = { link = 'FloatBorder' },
      NeoTreeFloatTitle = { link = 'FloatTitle' },
      NeoTreeDirectoryName = { fg = ui.fg_dim },
      NeoTreeRootName = { fg = syn.identifier, bold = true },
      NeoTreeDirectoryIcon = { fg = syn.special1 },
      NeoTreeIndentMarker = { fg = ui.nontext },
      NeoTreeCursorLine = { fg = ui.fg, bg = ui.bg_visual, bold = true },
      NeoTreeWinSeparator = { link = 'WinSeparator' },
      NeoTreeGitUntracked = { fg = ui.special },
      NeoTreeGitModified = { fg = syn.identifier },
      NeoTreeGitUnstaged = { link = 'NeoTreeGitModified' },

      -- Pickers and key hints
      TelescopeNormal = { link = 'NormalFloat' },
      TelescopePromptNormal = { link = 'TelescopeNormal' },
      TelescopeResultsNormal = { link = 'TelescopeNormal' },
      TelescopePreviewNormal = { link = 'TelescopeNormal' },
      TelescopeBorder = { link = 'FloatBorder' },
      TelescopeTitle = { link = 'FloatTitle' },
      TelescopeMatching = { fg = syn.special1, bold = true },
      TelescopeSelection = { fg = ui.fg, bg = ui.bg_visual, bold = true },
      TelescopeSelectionCaret = { fg = syn.identifier, bg = ui.bg_visual, bold = true },
      TelescopePromptPrefix = { fg = syn.special1 },
      WhichKey = { fg = syn.special1 },
      WhichKeyDesc = { fg = ui.fg },
    }
  end,
}

-- vim: ts=2 sts=2 sw=2 et
