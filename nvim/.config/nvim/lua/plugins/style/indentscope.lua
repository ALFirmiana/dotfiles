local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'nvim-mini/mini.nvim' }

require('mini.indentscope').setup()

-- vim: ts=2 sts=2 sw=2 et
