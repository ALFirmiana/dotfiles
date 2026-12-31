local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'nvim-mini/mini.nvim' }

local tabline = require 'mini.tabline'
tabline.setup {
  format = function(buf, name) return ' ' .. tabline.default_format(buf, name) .. (vim.bo[buf].modified and '● ' or ' ') end,
}

-- vim: ts=2 sts=2 sw=2 et
