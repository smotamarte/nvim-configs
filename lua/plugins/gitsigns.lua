-- lua/plugins/gitsigns.lua

local gs = require('gitsigns')

gs.setup {
  current_line_blame = false, -- toggled with <leader>gB
  current_line_blame_opts = {
    delay = 0,
    virt_text_pos = 'eol',
  },
}

local function notify(name, on)
  vim.notify(name .. (on and ': on' or ': off'))
end

-- side buffer with full git blame; pressing it again closes it
vim.keymap.set('n', '<leader>gb', function()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    if vim.bo[buf].filetype == 'gitsigns-blame' then
      vim.api.nvim_win_close(win, true)
      return
    end
  end
  gs.blame()
end, { desc = 'Toggle git blame side buffer' })

-- inline blame virtual text on the current line ("blame over")
vim.keymap.set('n', '<leader>gB', function()
  notify('Inline blame', gs.toggle_current_line_blame())
  gs.refresh()
  vim.cmd('doautocmd CursorMoved')
end, { desc = 'Toggle inline git blame' })

-- inline diff: deleted lines as virtual lines + changed lines/words highlighted
local inline_diff = false
vim.keymap.set('n', '<leader>gd', function()
  inline_diff = not inline_diff
  gs.toggle_deleted(inline_diff)
  gs.toggle_linehl(inline_diff)
  gs.toggle_word_diff(inline_diff)
  gs.refresh()
  notify('Inline diff', inline_diff)
end, { desc = 'Toggle inline git diff' })
