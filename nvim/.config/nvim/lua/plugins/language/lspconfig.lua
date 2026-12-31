local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'j-hui/fidget.nvim' }
require('fidget').setup {}

-- [[ LSP attachment ]]
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc, mode)
      mode = mode or 'n'
      vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
    end

    map('grn', vim.lsp.buf.rename, '[R]e[n]ame')
    map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })
    map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
    map('gh', vim.lsp.buf.hover, '[G]oto [H]over Documentation')

    local client = vim.lsp.get_client_by_id(event.data.client_id)

    -- Highlight references while the cursor rests on a symbol.
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
        end,
      })
    end

    if client and client:supports_method('textDocument/inlayHint', event.buf) then
      map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, '[T]oggle Inlay [H]ints')
    end
  end,
})

-- [[ Language servers ]]
---@type table<string, vim.lsp.Config>
local servers = {
  -- Bash
  bashls = {},

  -- C/C++
  clangd = {},

  -- Lua
  lua_ls = {
    on_init = function(client)
      -- Delegate formatting to StyLua.
      client.server_capabilities.documentFormattingProvider = false
      client.server_capabilities.documentRangeFormattingProvider = false

      -- Respect project-specific LuaLS configuration.
      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
      end

      local settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
      settings.Lua = vim.tbl_deep_extend('force', settings.Lua, {
        runtime = {
          version = 'LuaJIT',
          path = { 'lua/?.lua', 'lua/?/init.lua' },
        },
        workspace = {
          checkThirdParty = false,
          library = vim.api.nvim_get_runtime_file('', true),
        },
      })
    end,
    ---@type lspconfig.settings.lua_ls
    settings = {
      Lua = {
        format = { enable = false },
      },
    },
  },
  stylua = {},

  -- Markdown
  marksman = {},

  -- Nix
  nil_ls = {},

  -- Python
  basedpyright = {},
  ruff = {
    init_options = {
      settings = {
        lineLength = 150,
        lint = {
          ignore = { 'E731' },
        },
      },
    },
  },

  -- Rust
  rust_analyzer = {
    settings = {
      ['rust-analyzer'] = {
        check = {
          command = 'clippy',
          extraArgs = { '--no-deps' },
        },
        cargo = {
          features = 'all',
        },
      },
    },
  },

  -- Typst
  tinymist = {
    settings = {
      formatterMode = 'typstyle',
      exportPdf = 'onSave',
    },
  },
}

vim.pack.add {
  gh 'neovim/nvim-lspconfig',
}

for name, server in pairs(servers) do
  vim.lsp.config(name, server)
  vim.lsp.enable(name)
end

return { servers = servers }

-- vim: ts=2 sts=2 sw=2 et
