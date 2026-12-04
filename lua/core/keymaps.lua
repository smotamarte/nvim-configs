-- lua/core/keymaps.lua

vim.g.mapleader = ' '

local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

map('n', '<Space>', '<Nop>')

-- Basic
map('n', '<Leader>w', '<Cmd>w<CR>', 'Save')
map('n', '<Leader>q', '<Cmd>q<CR>', 'Quit')
map('n', '<Leader>x', '<Cmd>x<CR>', 'Save and quit')
map('v', '<Leader>y', '"+y', 'Yank to clipboard')

-- Windows
map('n', '<Leader>sv', '<C-w>v', 'Split vertically')
map('n', '<Leader>sh', '<C-w>s', 'Split horizontally')
map('n', '<Leader>se', '<C-w>=', 'Equalize window sizes')
map('n', '<Leader>sx', '<Cmd>close<CR>', 'Close window')

-- Navigation
map('n', '<Leader>h', '<C-w>h', 'Window left')
map('n', '<Leader>j', '<C-w>j', 'Window below')
map('n', '<Leader>k', '<C-w>k', 'Window above')
map('n', '<Leader>l', '<C-w>l', 'Window right')

-- File explorer
map('n', '<Leader>e', '<Cmd>NvimTreeToggle<CR>', 'Toggle file explorer')

-- Telescope
map('n', '<Leader>ff', '<Cmd>Telescope find_files<CR>', 'Find files')
map('n', '<Leader>fg', '<Cmd>Telescope live_grep<CR>', 'Live grep')
map('n', '<Leader>fb', '<Cmd>Telescope buffers<CR>', 'List buffers')
map('n', '<Leader>fh', '<Cmd>Telescope help_tags<CR>', 'Help tags')

-- LSP: show active clients for the current buffer
map('n', '<Leader>li', function()
  local clients = vim.lsp.get_clients({ bufnr = 0 })
  if vim.tbl_isempty(clients) then
    vim.notify('No active LSP clients for current buffer', vim.log.levels.WARN)
    return
  end

  local info = { '=== Active LSP Clients ===' }
  for _, client in ipairs(clients) do
    local cfg = client.config
    vim.list_extend(info, {
      string.format('• [%d] %s', client.id, client.name),
      string.format('  Root Dir: %s', cfg.root_dir or 'N/A'),
    })
    if cfg.cmd and type(cfg.cmd) == 'table' then
      info[#info + 1] = '  Command:  ' .. table.concat(cfg.cmd, ' ')
    end
    if cfg.filetypes then
      info[#info + 1] = '  Files:    ' .. table.concat(cfg.filetypes, ', ')
    end
  end
  vim.notify(table.concat(info, '\n'), vim.log.levels.INFO)
end, 'LSP: list active clients for current buffer')
