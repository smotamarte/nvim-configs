-- Core editor & window keymaps (plugin keymaps live alongside their plugin in plugin/)

local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

map('n', '<Space>', '<Nop>', 'Leader prefix')

-- File & clipboard
map('n', '<Leader>w', '<Cmd>w<CR>', 'Save buffer')
map('n', '<Leader>q', '<Cmd>q<CR>', 'Quit window')
map('n', '<Leader>x', '<Cmd>x<CR>', 'Save and quit')
map('v', '<Leader>y', '"+y', 'Yank selection to system clipboard')

-- Window splits
map('n', '<Leader>sv', '<C-w>v', 'Split window vertically')
map('n', '<Leader>sh', '<C-w>s', 'Split window horizontally')
map('n', '<Leader>se', '<C-w>=', 'Equalize window sizes')
map('n', '<Leader>sx', '<Cmd>close<CR>', 'Close current split')

-- Window focus navigation
map('n', '<Leader>h', '<C-w>h', 'Focus window left')
map('n', '<Leader>j', '<C-w>j', 'Focus window below')
map('n', '<Leader>k', '<C-w>k', 'Focus window above')
map('n', '<Leader>l', '<C-w>l', 'Focus window right')
