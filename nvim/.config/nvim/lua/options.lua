vim.loader.enable()

-- Set the leaders before loading keymaps and plugins.
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true

-- [[ Line numbers ]]
vim.o.number = true
vim.o.relativenumber = true

-- [[ Indentation ]]
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Use literal tabs in Makefile recipes.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'make',
  callback = function() vim.opt_local.expandtab = false end,
})

-- [[ Interface ]]
vim.o.mouse = 'a'
vim.o.laststatus = 3
vim.o.winborder = 'rounded'
-- The statusline already shows the current mode.
vim.o.showmode = false

-- [[ Clipboard ]]
if vim.env.SSH_TTY or vim.env.SSH_CONNECTION then vim.g.clipboard = 'osc52' end
-- Defer clipboard provider detection until after startup.
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- [[ Editing ]]
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true

-- [[ Windows and timing ]]
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true

-- [[ Display ]]
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.fillchars:append { eob = ' ' }
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.scrolloff = 10

-- Prompt before abandoning unsaved changes.
vim.o.confirm = true

-- Do not continue comments automatically on new lines.
vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function() vim.opt_local.formatoptions:remove { 'r', 'o' } end,
})

-- vim: ts=2 sts=2 sw=2 et
