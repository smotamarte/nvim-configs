-- Core editor options (relies on Neovim 0.13 built-in defaults everywhere else)

-- Gutter: relativenumber populates v:relnum for config.statuscolumn;
-- number stays off so the built-in column doesn't duplicate ours.
vim.opt.number = false
vim.opt.relativenumber = true
vim.opt.signcolumn = 'yes'

-- Native insert-mode autocompletion (:help ins-autocompletion)
vim.opt.autocomplete = true
vim.opt.complete = 'o,.,w,b,u'
vim.opt.completeopt = { 'menuone', 'noselect', 'popup', 'fuzzy' }

-- Native command-line popup menu (:help cmdline-autocompletion)
vim.opt.wildmode = 'noselect:lastused,full'
vim.opt.wildoptions = 'pum'
