-- File explorer sidebar (nvim-tree.lua)

require('nvim-tree').setup({
  renderer = {
    group_empty = true, -- Collapse single-child folder chains (e.g. src/main/com)
  },
})

vim.keymap.set('n', '<Leader>e', '<Cmd>NvimTreeToggle<CR>', {
  silent = true,
  desc = 'Toggle file explorer',
})

local function is_real_window(win)
  if vim.api.nvim_win_get_config(win).relative ~= '' then
    return false
  end
  local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(win))
  return not bufname:match('NvimTree_')
end

local function real_window_count()
  return #vim.tbl_filter(is_real_window, vim.api.nvim_list_wins())
end

-- `:q` quits Neovim completely when at most one non-tree window remains
vim.keymap.set('ca', 'q', function()
  if vim.fn.getcmdtype() == ':' and vim.fn.getcmdline() == 'q' and real_window_count() <= 1 then
    return 'qa'
  end
  return 'q'
end, { expr = true, desc = 'Quit all when nvim-tree is the only other split' })
