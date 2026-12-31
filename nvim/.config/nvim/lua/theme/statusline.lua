local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'nvim-mini/mini.nvim' }

local status = require 'mini.statusline'

-- Literal paths and branch names can contain statusline format characters.
local function escape(text) return (text:gsub('%%', '%%%%')) end

local function filename()
  if vim.bo.buftype ~= '' then return '%t' end
  local path = vim.fn.expand '%:~:.'
  if vim.fn.strdisplaywidth(path) > vim.o.columns * 0.46 then
    local tail = path:match '(/[^/]+/[^/]+)$'
    if tail then return '…' .. escape(tail) .. '%r' end
  end
  return '%f%r'
end

local function editor()
  local mode, hl = status.section_mode { trunc_width = math.huge }
  local git = status.section_git { trunc_width = 72 }
  local diagnostics = status.section_diagnostics { icon = '', trunc_width = 50 }
  local search = status.section_searchcount { trunc_width = 60 }
  local ft = vim.bo.filetype

  return status.combine_groups {
    '%#StatusLineStar# ✦',
    { hl = hl, strings = { mode } },
    { hl = 'MiniStatuslineDevinfo', strings = { escape(git) } },
    { hl = 'StatusLine', strings = { git ~= '' and '·' or '' } },
    '%<',
    { hl = 'MiniStatuslineFilename', strings = { filename() } },
    '%=',
    { hl = 'StatusLine', strings = { diagnostics, search, ft, ft ~= '' and '·' or '' } },
    { hl = 'MiniStatuslineFileinfo', strings = { '%l:%v' } },
  }
end

local function hint(key, action) return '%#StatusLineAccent#' .. key .. '%#StatusLine# ' .. action .. '  ' end

-- The tree can clip names, so keep the full relative path in the statusline.
local function tree()
  local state = require('neo-tree.sources.manager').get_state_for_window()
  -- On reopen, the previous tree may no longer have a window.
  local node = state and state.tree and state.tree:get_node(vim.fn.line '.')
  local path = node and node.path and vim.fn.fnamemodify(node.path, ':~:.') or ''
  if node and node.path == vim.fn.getcwd() then path = vim.fs.basename(node.path) end
  return '%#StatusLineAccent# 󰙅  Files  %#StatusLine#·  %#MiniStatuslineFilename#%<'
    .. escape(path)
    .. '%#StatusLine#%='
    .. (vim.b.neo_tree_position == 'float' and hint('↵', 'Open') or hint('e', 'Width'))
    .. '  '
    .. hint('\\', 'Close')
end

local function telescope()
  local picker = require('telescope.actions.state').get_current_picker(vim.api.nvim_get_current_buf())
  local title = picker and picker.prompt_title or 'Search'
  return '%#StatusLineAccent#    %<' .. escape(title) .. '%#StatusLine#%=' .. hint('↵', 'Select') .. '  ' .. hint('C-c', 'Close')
end

local function active()
  local ft = vim.bo.filetype
  -- Compact layouts keep the picker hints here when the artwork is hidden.
  local origin = vim.b.starter_origin
  local parent = ft == 'neo-tree' and vim.api.nvim_win_get_config(0).win
  local starter_tree = parent and vim.bo[vim.api.nvim_win_get_buf(parent)].filetype == 'ministarter'
  if ft == 'ministarter' or starter_tree or origin then
    local compact = origin and not vim.b[origin].starter_has_art
    local actions = compact and '  ' .. hint('↵', 'Apply') .. hint('C-c', 'Cancel') or ''
    return actions .. '%#StatusLine#%=nvim ' .. tostring(vim.version()) .. '  '
  end
  if ft == 'neo-tree' then return tree() end
  if ft == 'TelescopePrompt' then return telescope() end
  return editor()
end

status.setup {
  use_icons = vim.g.have_nerd_font,
  content = { active = active },
}

-- vim: ts=2 sts=2 sw=2 et
