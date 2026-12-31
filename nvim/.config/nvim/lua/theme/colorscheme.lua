local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'folke/tokyonight.nvim',
  { src = gh 'catppuccin/nvim', name = 'catppuccin' },
}

---@diagnostic disable-next-line: missing-fields
require('tokyonight').setup {
  transparent = true,
  styles = {
    comments = { italic = false },
  },
}

require('catppuccin').setup {
  flavour = 'macchiato',
  transparent_background = true,
  float = {
    transparent = false,
    solid = false,
  },
  custom_highlights = function(c)
    return {
      -- Windows
      LineNr = { fg = c.overlay0 },
      LineNrAbove = { link = 'LineNr' },
      LineNrBelow = { link = 'LineNr' },
      CursorLineNr = { fg = c.peach, style = { 'bold' } },
      WinSeparator = { fg = c.surface1 },
      WinBar = { fg = c.teal, bg = c.none, style = { 'bold' } },
      WinBarNC = { fg = c.overlay2, bg = c.none },
      FloatBorder = { fg = c.overlay0, bg = c.mantle },
      FloatTitle = { fg = c.teal, bg = c.mantle, style = { 'bold' } },

      -- Buffers
      MiniTablineCurrent = { fg = c.teal, bg = c.base, style = { 'bold' } },
      MiniTablineVisible = { fg = c.blue, bg = c.mantle },
      MiniTablineHidden = { fg = c.overlay2, bg = c.mantle },
      MiniTablineFill = { link = 'MiniTablineHidden' },
      MiniTablineModifiedCurrent = { link = 'MiniTablineCurrent' },
      MiniTablineModifiedVisible = { link = 'MiniTablineVisible' },
      MiniTablineModifiedHidden = { link = 'MiniTablineHidden' },

      -- Statusline
      StatusLine = { fg = c.overlay2, bg = c.mantle },
      StatusLineNC = { link = 'StatusLine' },
      StatusLineAccent = { fg = c.teal, bg = c.mantle, style = { 'bold' } },
      MiniStatuslineModeNormal = { fg = c.mantle, bg = c.teal, style = { 'bold' } },
      MiniStatuslineModeInsert = { fg = c.mantle, bg = c.mauve, style = { 'bold' } },
      MiniStatuslineModeVisual = { fg = c.mantle, bg = c.blue, style = { 'bold' } },
      MiniStatuslineDevinfo = { fg = c.blue, bg = c.mantle },
      MiniStatuslineFilename = { fg = c.text, bg = c.mantle },
      MiniStatuslineFileinfo = { fg = c.mauve, bg = c.mantle },

      -- File tree
      NeoTreeRootName = { fg = c.peach, style = { 'bold' } },
      NeoTreeDirectoryIcon = { fg = c.teal },
      NeoTreeIndentMarker = { fg = c.surface2 },
      NeoTreeCursorLine = { fg = c.text, bg = c.surface0, style = { 'bold' } },
      NeoTreeWinSeparator = { link = 'WinSeparator' },
      NeoTreeGitUntracked = { fg = c.overlay2 },
      NeoTreeGitModified = { fg = c.peach },
      NeoTreeGitUnstaged = { link = 'NeoTreeGitModified' },

      -- Pickers and key hints
      TelescopeMatching = { fg = c.teal, style = { 'bold' } },
      TelescopeSelection = { fg = c.text, bg = c.surface0, style = { 'bold' } },
      TelescopeSelectionCaret = { fg = c.peach, bg = c.surface0, style = { 'bold' } },
      TelescopePromptPrefix = { fg = c.teal },
      WhichKey = { fg = c.teal },
      WhichKeyDesc = { fg = c.text },
    }
  end,
}

vim.o.winborder = 'rounded'
vim.cmd.colorscheme 'catppuccin'

-- vim: ts=2 sts=2 sw=2 et
