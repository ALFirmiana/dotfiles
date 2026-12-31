vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- [[ Diagnostics ]]
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = 'rounded',
    source = 'if_many',
    close_events = { 'CursorMoved', 'CursorMovedI', 'InsertCharPre', 'InsertEnter' },
  },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_lines = false,
}

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Line diagnostics' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Buffer diagnostics' })

-- [[ Terminal ]]
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- [[ Windows and buffers ]]
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
vim.keymap.set('n', '<C-\\>', '<Cmd>vnew<CR>', { desc = 'New vertical split' })
vim.keymap.set('n', '<C-->', '<Cmd>close<CR>', { desc = 'Close current window' })

vim.keymap.set('n', '<C-S-h>', '<Cmd>bprevious<CR>', { desc = 'Previous buffer' })
vim.keymap.set('n', '<C-S-l>', '<Cmd>bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<leader>dd', function() require('mini.bufremove').delete(0, false) end, { desc = 'Close current buffer' })

-- [[ Movement ]]
-- Move five screen lines at a time. Neoscroll overrides J/K when enabled.
vim.keymap.set({ 'v', 'n' }, 'J', '5gj')
vim.keymap.set({ 'v', 'n' }, 'K', '5gk')

-- Move by screen line, including within wrapped text.
vim.keymap.set({ 'v', 'n' }, 'j', 'gj')
vim.keymap.set({ 'v', 'n' }, 'k', 'gk')

-- [[ Yank highlight ]]
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- vim: ts=2 sts=2 sw=2 et
