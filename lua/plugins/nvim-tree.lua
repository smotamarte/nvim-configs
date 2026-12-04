-- lua/plugins/nvim-tree.lua

-- disable netrw (recommended by nvim-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('nvim-tree').setup {
  renderer = {
    group_empty = true, -- collapse folders that only contain another folder (e.g. src/main/com)
  },
}

local function is_real_window(win)
  if vim.api.nvim_win_get_config(win).relative ~= '' then
    return false -- floating
  end
  local bufname = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(win))
  return not bufname:match('NvimTree_')
end

local function real_window_count()
  return #vim.tbl_filter(is_real_window, vim.api.nvim_list_wins())
end

-- `:q` quits Neovim entirely (nvim-tree included) when at most one non-tree
-- window is left, from any window. With two or more, it closes only the
-- current window as usual.
vim.keymap.set('ca', 'q', function()
  if vim.fn.getcmdtype() == ':' and vim.fn.getcmdline() == 'q' and real_window_count() <= 1 then
    return 'qa'
  end
  return 'q'
end, { expr = true })
