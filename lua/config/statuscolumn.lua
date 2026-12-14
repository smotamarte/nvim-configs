-- Dual gutter showing absolute line number + relative distance from cursor

local M = {}

local STATUSCOLUMN = "%s%=%{%v:lua.require('config.statuscolumn').render()%}"

local excluded_filetypes = {
  NvimTree = true,
  dir = true,
  netrw = true,
}

function M.render()
  return string.format('%3d %2d ', vim.v.lnum, vim.v.relnum)
end

vim.opt.statuscolumn = STATUSCOLUMN

vim.api.nvim_create_autocmd({ 'BufWinEnter', 'WinEnter', 'BufEnter' }, {
  group = vim.api.nvim_create_augroup('DualStatusColumn', { clear = true }),
  desc = 'Apply dual line-number statuscolumn to normal editing windows',
  callback = function()
    if excluded_filetypes[vim.bo.filetype] then
      vim.wo.statuscolumn = ''
      vim.wo.relativenumber = false
      vim.wo.number = false
    else
      vim.wo.statuscolumn = STATUSCOLUMN
    end
  end,
})

return M
