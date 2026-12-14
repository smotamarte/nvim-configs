-- Fuzzy finder (telescope.nvim)
-- Note: `:Telescope` is registered automatically by telescope's plugin/ script;
-- defer `setup()` so initial UI paint isn't blocked.

vim.schedule(function()
  require('telescope').setup({})
end)

local function map(lhs, cmd, desc)
  vim.keymap.set('n', lhs, cmd, { silent = true, desc = desc })
end

map('<Leader>ff', '<Cmd>Telescope find_files<CR>', 'Find files')
map('<Leader>fg', '<Cmd>Telescope live_grep<CR>', 'Live grep')
map('<Leader>fb', '<Cmd>Telescope buffers<CR>', 'List open buffers')
map('<Leader>fh', '<Cmd>Telescope help_tags<CR>', 'Search help tags')
