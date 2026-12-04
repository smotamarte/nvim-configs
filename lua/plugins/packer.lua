-- lua/plugins/packer.lua

-- Bootstrap packer on first run
local function ensure_packer()
  local install_path = vim.fn.stdpath('data') .. '/site/pack/packer/start/packer.nvim'
  if vim.fn.empty(vim.fn.glob(install_path)) == 0 then
    return false
  end
  vim.fn.system({ 'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path })
  vim.cmd.packadd('packer.nvim')
  return true
end

local packer_bootstrap = ensure_packer()

-- Attach the matching lua/plugins/<module>.lua as the plugin's config.
-- Must be a code string: packer dumps config functions, which loses upvalues.
local function configured(spec, module)
  spec.config = string.format("require('plugins.%s')", module)
  return spec
end

return require('packer').startup(function(use)
  use 'wbthomason/packer.nvim' -- packer manages itself
  use 'morhetz/gruvbox'
  use 'nvim-lua/plenary.nvim'

  use(configured({ 'neovim/nvim-lspconfig' }, 'lspconfig'))

  -- Completion
  use(configured({ 'hrsh7th/nvim-cmp' }, 'cmp'))
  use 'hrsh7th/cmp-nvim-lsp'
  use 'hrsh7th/cmp-buffer'
  use 'hrsh7th/cmp-path'
  use 'hrsh7th/cmp-cmdline'
  use 'hrsh7th/cmp-nvim-lua'

  -- Formatting / diagnostics via LSP
  use { 'nvimtools/none-ls.nvim', requires = { 'nvim-lspconfig' } }

  use { 'nvim-telescope/telescope.nvim', requires = { 'nvim-lua/plenary.nvim' } }

  use {
    'TimUntersberger/neogit',
    requires = { 'nvim-lua/plenary.nvim', 'sindrets/diffview.nvim' },
    config = function() require('neogit').setup() end,
  }

  use(configured({ 'nvim-treesitter/nvim-treesitter', run = ':TSUpdate' }, 'treesitter'))

  use(configured({
    'nvim-tree/nvim-tree.lua',
    requires = { 'nvim-tree/nvim-web-devicons' },
  }, 'nvim-tree'))

  use(configured({ 'lewis6991/gitsigns.nvim' }, 'gitsigns'))

  if packer_bootstrap then
    require('packer').sync()
  end
end)
