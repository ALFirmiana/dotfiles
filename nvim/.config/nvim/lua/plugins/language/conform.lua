local function gh(repo) return 'https://github.com/' .. repo end

-- [[ Formatting ]]
vim.pack.add { gh 'stevearc/conform.nvim' }
local conform = require 'conform'

conform.setup {
  notify_on_error = false,

  format_on_save = function(bufnr)
    local enabled_filetypes = {
      -- lua = true,
      -- python = true,
    }
    if enabled_filetypes[vim.bo[bufnr].filetype] then
      return { timeout_ms = 500 }
    else
      return nil
    end
  end,

  default_format_opts = {
    lsp_format = 'fallback',
  },

  formatters_by_ft = {},
}

vim.keymap.set({ 'n', 'v' }, '<leader>f', function() conform.format { async = true } end, { desc = '[F]ormat buffer or selection' })

-- vim: ts=2 sts=2 sw=2 et
