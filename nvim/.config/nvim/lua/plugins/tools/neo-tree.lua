local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  { src = gh 'nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  gh 'nvim-lua/plenary.nvim',
  gh 'MunifTanjim/nui.nvim',
}

-- Keep the root short without changing the path used by tree commands.
local function name(config, node, state)
  local item = require('neo-tree.sources.common.components').name(config, node, state)
  if node:get_depth() == 1 and node.type == 'directory' and node.path ~= '/' then item.text = vim.fs.basename(node.path) end
  return item
end

-- On resize the tree has focus, but the layout belongs to its parent window.
local function popup()
  local parent = vim.api.nvim_win_get_config(0).win
  local buf = vim.api.nvim_win_get_buf(parent or 0)
  return vim.b[buf].neo_tree_popup or require('neo-tree.defaults').window.popup
end

require('neo-tree').setup {
  popup_border_style = 'rounded',
  window = {
    width = 28,
    relative = function() return vim.b.neo_tree_popup and 'win' or 'editor' end,
    popup = {
      border = 'none',
      position = function() return popup().position end,
      size = function() return popup().size end,
    },
  },
  event_handlers = {
    { event = 'neo_tree_buffer_enter', handler = function() vim.b.miniindentscope_disable = true end },
  },
  default_component_configs = {
    name = { use_git_status_colors = false },
    icon = { folder_closed = '󰉋', folder_open = '󰝰' },
    git_status = { symbols = { untracked = '?', unstaged = '', modified = '●' } },
  },
  filesystem = {
    group_empty_dirs = true,
    filtered_items = { show_hidden_count = false },
    components = { name = name },
  },
}

-- Reveal only files under the working directory to keep the tree root stable.
local function is_file_in_cwd(path)
  if path == '' then return false end
  local cwd = vim.fs.normalize(vim.fn.getcwd()) .. '/'
  return vim.fs.normalize(path):sub(1, #cwd) == cwd
end

vim.keymap.set('n', '\\', function()
  if vim.bo.filetype == 'neo-tree' then
    -- Close only the focused tree, even when several sources are open.
    require('neo-tree.command').execute { action = 'close', source = vim.b.neo_tree_source }
    return
  end

  local path = vim.api.nvim_buf_get_name(0)
  local is_file = vim.bo.buftype == '' and path ~= '' and vim.fn.filereadable(path) == 1
  if is_file and is_file_in_cwd(path) then
    vim.cmd 'Neotree reveal left'
  else
    vim.cmd 'Neotree focus left'
  end
end, { desc = 'NeoTree open/focus/close', silent = true })

-- vim: ts=2 sts=2 sw=2 et
