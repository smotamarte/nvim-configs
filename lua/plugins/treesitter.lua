-- lua/plugins/treesitter.lua

require('nvim-treesitter').setup({
  ensure_installed = { 'rust', 'lua', 'python', 'javascript', 'java' },
})
