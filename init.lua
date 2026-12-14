vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Disable netrw early so nvim-tree handles directory buffers cleanly
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require('config.options')
require('config.keymaps')
require('config.autocmds')
require('config.statuscolumn')

local function gh(repo)
  return 'https://github.com/' .. repo
end

-- Update Treesitter parsers automatically whenever nvim-treesitter updates
vim.api.nvim_create_autocmd('PackChanged', {
  group = vim.api.nvim_create_augroup('PackHooks', { clear = true }),
  callback = function(ev)
    if ev.data.spec.name == 'nvim-treesitter' and ev.data.kind == 'update' then
      if not ev.data.active then
        vim.cmd.packadd('nvim-treesitter')
      end
      vim.cmd('TSUpdate')
    end
  end,
})

vim.pack.add({
  -- Theme & icons
  gh('ellisonleao/gruvbox.nvim'),
  gh('nvim-tree/nvim-web-devicons'),

  -- Shared library
  gh('nvim-lua/plenary.nvim'),

  -- LSP, syntax & navigation
  gh('neovim/nvim-lspconfig'),
  gh('nvim-treesitter/nvim-treesitter'),
  gh('nvim-telescope/telescope.nvim'),
  gh('nvim-tree/nvim-tree.lua'),

  -- Git
  gh('lewis6991/gitsigns.nvim'),
  gh('sindrets/diffview.nvim'),
  gh('NeogitOrg/neogit'),
})

vim.cmd.colorscheme('gruvbox')
