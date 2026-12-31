-- NixOS supplies the language tools directly.
if vim.uv.fs_stat '/etc/NIXOS' ~= nil then return end

local function gh(repo) return 'https://github.com/' .. repo end

local servers = require('plugins.language.lspconfig').servers

vim.pack.add {
  gh 'mason-org/mason.nvim',
  gh 'mason-org/mason-lspconfig.nvim',
  gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  gh 'jay-babu/mason-nvim-dap.nvim',
}

require('mason').setup {}

-- Map server names to Mason packages. lspconfig.lua enables the servers.
require('mason-lspconfig').setup {
  automatic_enable = false,
}

-- Rustup provides rust-analyzer and Nix provides nil.
local NOT_MASON = { 'rust_analyzer', 'nil_ls' }
local ensure_installed = vim.tbl_filter(function(name) return not vim.tbl_contains(NOT_MASON, name) end, vim.tbl_keys(servers))
vim.list_extend(ensure_installed, {
  -- Extra tools outside the LSP server list.
})

require('mason-tool-installer').setup { ensure_installed = ensure_installed }

require('mason-nvim-dap').setup {
  automatic_installation = true,
  handlers = {},
  ensure_installed = {},
}

-- vim: ts=2 sts=2 sw=2 et
