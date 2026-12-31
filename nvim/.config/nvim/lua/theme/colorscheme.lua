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
      CursorLine = { bg = c.none },
      WinSeparator = { fg = c.surface1 },
      WinBar = { fg = c.teal, bg = c.none, style = { 'bold' } },
      WinBarNC = { fg = c.overlay2, bg = c.none },
      FloatBorder = { fg = c.overlay0, bg = c.mantle },
      FloatTitle = { fg = c.teal, bg = c.mantle, style = { 'bold' } },

      -- Buffers
      MiniTablineCurrent = { fg = c.teal, bg = c.none, style = { 'bold' } },
      MiniTablineVisible = { fg = c.blue, bg = c.none },
      MiniTablineHidden = { fg = c.overlay2, bg = c.none },
      MiniTablineFill = { link = 'MiniTablineHidden' },
      MiniTablineModifiedCurrent = { link = 'MiniTablineCurrent' },
      MiniTablineModifiedVisible = { link = 'MiniTablineVisible' },
      MiniTablineModifiedHidden = { link = 'MiniTablineHidden' },
      MiniTablineTabpagesection = { fg = c.mauve, bg = c.none },

      -- Statusline
      StatusLine = { fg = c.overlay2, bg = c.none },
      StatusLineNC = { link = 'StatusLine' },
      StatusLineAccent = { fg = c.teal, bg = c.none, style = { 'bold' } },
      StatusLineStar = { fg = c.peach, bg = c.none },
      MiniStatuslineModeNormal = { fg = c.teal, bg = c.none, style = { 'bold' } },
      MiniStatuslineModeInsert = { fg = c.mauve, bg = c.none, style = { 'bold' } },
      MiniStatuslineModeVisual = { fg = c.blue, bg = c.none, style = { 'bold' } },
      MiniStatuslineModeReplace = { fg = c.red, bg = c.none, style = { 'bold' } },
      MiniStatuslineModeCommand = { fg = c.peach, bg = c.none, style = { 'bold' } },
      MiniStatuslineModeOther = { link = 'MiniStatuslineModeNormal' },
      MiniStatuslineDevinfo = { fg = c.blue, bg = c.none },
      MiniStatuslineFilename = { fg = c.text, bg = c.none },
      MiniStatuslineFileinfo = { fg = c.mauve, bg = c.none },

      -- File tree
      NeoTreeFloatNormal = { link = 'NormalFloat' },
      NeoTreeFloatBorder = { link = 'FloatBorder' },
      NeoTreeFloatTitle = { link = 'FloatTitle' },
      NeoTreeDirectoryName = { fg = c.subtext1 },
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
