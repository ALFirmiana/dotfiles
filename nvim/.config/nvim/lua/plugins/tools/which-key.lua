local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
  delay = 0,
  win = { border = 'rounded', title = false },
  layout = { width = { min = 22, max = 32 }, spacing = 4 },
  show_help = false,
  icons = {
    keys = { Space = '␣' },
    separator = '›',
    mappings = false,
    group = '',
  },
  spec = {
    { '<leader>a', group = 'AI', mode = { 'n', 'v' } },
    { '<leader>s', group = 'Search', mode = { 'n', 'v' } },
    { '<leader>t', group = 'Toggle' },
    { '<leader>h', group = 'Git hunk', mode = { 'n', 'v' } },
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
  },
}

-- vim: ts=2 sts=2 sw=2 et
