-- lua/core/settings.lua

-- Gutter: absolute line number | relative distance from cursor.
-- relativenumber must stay on so Neovim populates v:relnum per line;
-- number must be off so the built-in column doesn't render on top of ours.
vim.opt.number = false
vim.opt.relativenumber = true
vim.opt.signcolumn = 'yes'

local STATUSCOLUMN = '%s%=%{%v:lua.dual_statuscolumn()%}'

function _G.dual_statuscolumn()
  return string.format('%3d %2d ', vim.v.lnum, vim.v.relnum)
end

vim.opt.statuscolumn = STATUSCOLUMN

-- statuscolumn is window-local, so re-apply it on window entry (and blank it
-- for file explorers, which shouldn't show line numbers).
local explorer_filetypes = { NvimTree = true, netrw = true }

vim.api.nvim_create_autocmd({ 'BufWinEnter', 'WinEnter', 'BufEnter' }, {
  group = vim.api.nvim_create_augroup('DualStatusColumn', { clear = true }),
  callback = function()
    if explorer_filetypes[vim.bo.filetype] then
      vim.wo.statuscolumn = ''
      vim.wo.relativenumber = false
      vim.wo.number = false
    else
      vim.wo.statuscolumn = STATUSCOLUMN
    end
  end,
})
