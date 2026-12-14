-- Git integrations (gitsigns.nvim, neogit, diffview.nvim)

local gs = require('gitsigns')

gs.setup({
  current_line_blame = false,
  current_line_blame_opts = {
    delay = 0,
    virt_text_pos = 'eol',
  },
})

vim.schedule(function()
  require('neogit').setup({
    integrations = {
      telescope = true,
      diffview = true,
    },
  })
end)

local function notify(name, enabled)
  vim.notify(name .. (enabled and ': on' or ': off'))
end

vim.keymap.set('n', '<Leader>gg', '<Cmd>Neogit<CR>', {
  silent = true,
  desc = 'Open Neogit status',
})

vim.keymap.set('n', '<Leader>gb', function()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == 'gitsigns-blame' then
      vim.api.nvim_win_close(win, true)
      return
    end
  end
  gs.blame()
end, { silent = true, desc = 'Toggle git blame side buffer' })

vim.keymap.set('n', '<Leader>gB', function()
  notify('Inline blame', gs.toggle_current_line_blame())
  gs.refresh()
  vim.cmd('doautocmd CursorMoved')
end, { silent = true, desc = 'Toggle inline git blame' })

local inline_diff = false
vim.keymap.set('n', '<Leader>gd', function()
  inline_diff = not inline_diff
  gs.toggle_deleted(inline_diff)
  gs.toggle_linehl(inline_diff)
  gs.toggle_word_diff(inline_diff)
  gs.refresh()
  notify('Inline diff', inline_diff)
end, { silent = true, desc = 'Toggle inline git diff' })
