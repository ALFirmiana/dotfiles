-- [[ Build hooks ]]
local function run_build(name, cmd, cwd)
  local result = vim.system(cmd, { cwd = cwd }):wait()
  if result.code ~= 0 then
    local stderr = result.stderr or ''
    local stdout = result.stdout or ''
    local output = stderr ~= '' and stderr or stdout
    if output == '' then output = 'No output from build command.' end
    vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name = ev.data.spec.name
    local kind = ev.data.kind
    if kind ~= 'install' and kind ~= 'update' then return end

    if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
      run_build(name, { 'make' }, ev.data.path)
      return
    end

    if name == 'LuaSnip' then
      if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then run_build(name, { 'make', 'install_jsregexp' }, ev.data.path) end
      return
    end

    if name == 'nvim-treesitter' then
      if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
      vim.cmd 'TSUpdate'
      return
    end
  end,
})

-- [[ Plugin maintenance ]]
-- <leader>pu updates the lockfile. Use <leader>ps after pulling it on another machine.
-- In the review window, :write applies changes and :quit discards them.
local function pack_update(target)
  if target == 'version' and vim.fn.exists ':packupdate' == 2 then
    vim.cmd 'packupdate'
    return
  end
  vim.pack.update(nil, { target = target })
end

vim.keymap.set('n', '<leader>pu', function() pack_update 'version' end, { desc = '[P]lugin [U]pdate to latest' })
vim.keymap.set('n', '<leader>ps', function() pack_update 'lockfile' end, { desc = '[P]lugin [S]ync to lockfile' })

-- vim: ts=2 sts=2 sw=2 et
