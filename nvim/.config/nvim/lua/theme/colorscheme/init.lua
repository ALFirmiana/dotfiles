-- The first entry is the default. Other variants remain available via :colorscheme.
local choices = {
  'catppuccin-macchiato',
  'catppuccin-frappe',
  'catppuccin-mocha',
  'tokyonight-moon',
  'kanagawa-wave',
  'kanagawa-dragon',
  'rose-pine-moon',
  'everforest',
}

local state_file = vim.fs.joinpath(vim.fn.stdpath 'state', 'colorscheme')
local group = vim.api.nvim_create_augroup('FirmianaColors', {})

-- Set up each theme on first use, including direct :colorscheme changes.
for _, name in ipairs { 'catppuccin', 'tokyonight', 'kanagawa', 'rose-pine', 'everforest' } do
  vim.api.nvim_create_autocmd('ColorSchemePre', {
    group = group,
    pattern = { name, name .. '-*' },
    callback = function() require('theme.colorscheme.' .. name) end,
  })
end

-- These themes report only their base name. Telescope needs the variant on cancel.
vim.api.nvim_create_autocmd('ColorScheme', {
  group = group,
  pattern = { 'kanagawa-*', 'rose-pine-*' },
  callback = function(event) vim.g.colors_name = event.match end,
})

-- [[ Local preference ]]
local saved = vim.fn.filereadable(state_file) == 1 and vim.fn.readfile(state_file, '', 1)[1]
local restored = vim.tbl_contains(choices, saved) and pcall(vim.cmd.colorscheme, saved)
if not restored then vim.cmd.colorscheme(choices[1]) end

-- Previews also fire ColorScheme. Save only after Telescope confirms the choice.
local function confirm(prompt)
  local entry = require('telescope.actions.state').get_selected_entry()
  if not entry then return end
  require('telescope.actions').select_default(prompt)
  vim.fn.writefile({ entry.value }, state_file)
end

-- [[ Theme picker ]]
-- Telescope uses one-based screen coordinates. Re-read the panel on resize.
local function starter_layout(win, buf)
  local panel = vim.b[buf].starter_panel
  local origin = vim.api.nvim_win_get_position(win)
  local top = origin[1] + 1
  local col = origin[2] + panel.position.col + 1
  local width = panel.size.width
  return {
    prompt = { line = top + panel.title_row, col = col, width = width, height = 1, border = false, enter = true },
    results = { line = top + panel.position.row, col = col, width = width, height = panel.size.height, border = false, enter = false },
  }
end

-- Keep the starter transparent without changing other Telescope windows.
local function blend_into_starter(prompt)
  local picker = require('telescope.actions.state').get_current_picker(prompt)
  for _, win in ipairs { picker.prompt_win, picker.results_win } do
    vim.wo[win].winhl = 'Normal:Normal,NormalFloat:Normal,EndOfBuffer:Normal'
  end
end

local function pick()
  -- A floating file tree shares its parent window's panel.
  local win = vim.api.nvim_win_get_config(0).win or vim.api.nvim_get_current_win()
  local buf = vim.api.nvim_win_get_buf(win)
  local panel = vim.b[buf].starter_panel
  local opts = {
    prompt_title = 'Theme',
    initial_mode = 'normal',
    scroll_strategy = 'cycle',
    enable_preview = true,
    previewer = false,
    cache_picker = false, -- Resume would reuse a stale preview and selection.
    -- Telescope's colors option would append every installed scheme.
    finder = require('telescope.finders').new_table { results = choices },
    default_selection_index = math.max(1, vim.fn.index(choices, vim.g.colors_name) + 1),
    selection_strategy = 'closest',
    attach_mappings = function(prompt, map)
      if panel then
        blend_into_starter(prompt)
        panel.attach_theme(buf, prompt, map)
      end
      map('n', '<C-c>', 'close')
      map({ 'i', 'n' }, '<CR>', confirm)
      return true
    end,
  }
  if panel then
    opts.prompt_prefix = '  Theme   '
    opts.selection_caret = '› '
    opts.entry_prefix = '  '
    opts.get_window_options = function() return starter_layout(win, buf) end
  else
    -- Leave room for the prompt and the three border rows.
    opts.layout_config = { anchor = 'SE', width = 32, height = #choices + 4 }
    opts = require('telescope.themes').get_dropdown(opts)
  end
  require('telescope.builtin').colorscheme(opts)
end

vim.keymap.set('n', '<leader>st', pick, { desc = 'Themes' })

-- vim: ts=2 sts=2 sw=2 et
