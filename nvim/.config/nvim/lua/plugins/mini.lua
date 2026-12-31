local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'nvim-mini/mini.nvim' }

if vim.g.have_nerd_font then
  require('mini.icons').setup()
  -- Telescope and other plugins expect the nvim-web-devicons API.
  MiniIcons.mock_nvim_web_devicons()
end

-- [[ Text objects ]]
require('mini.ai').setup {
  -- Keep built-in incremental selection mappings available.
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}

require('mini.surround').setup()

-- vim: ts=2 sts=2 sw=2 et
