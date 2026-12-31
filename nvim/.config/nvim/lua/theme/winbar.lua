local api = vim.api
local title = '  %t %m'

-- Only editing splits need titles. Ignore sidebars, help and floating windows.
local function update()
  local editors = {}
  for _, win in ipairs(api.nvim_tabpage_list_wins(0)) do
    if api.nvim_win_get_config(win).relative == '' then
      if vim.bo[api.nvim_win_get_buf(win)].buftype == '' then
        table.insert(editors, win)
      elseif vim.wo[win].winbar == title then
        vim.wo[win].winbar = ''
      end
    end
  end

  local value = #editors > 1 and title or ''
  for _, win in ipairs(editors) do
    -- Leave other plugins' window titles alone.
    local current = vim.wo[win].winbar
    if current ~= value and (current == '' or current == title) then vim.wo[win].winbar = value end
  end
end

api.nvim_create_autocmd({ 'WinResized', 'BufWinEnter', 'TabEnter' }, {
  group = api.nvim_create_augroup('FirmianaWinbar', {}),
  callback = update,
})
update()

-- vim: ts=2 sts=2 sw=2 et
