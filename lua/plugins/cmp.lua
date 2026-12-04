-- lua/plugins/cmp.lua

local cmp = require('cmp')

vim.o.completeopt = 'menu,menuone,noselect'

-- Tab / Shift-Tab cycle the menu when visible, otherwise behave normally
local function cycle(select)
  return cmp.mapping(function(fallback)
    if cmp.visible() then
      select()
    else
      fallback()
    end
  end, { 'i', 's' })
end

cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cycle(cmp.select_next_item),
    ['<S-Tab>'] = cycle(cmp.select_prev_item),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'nvim_lua' },
    { name = 'buffer' },
    { name = 'path' },
  }),
  experimental = { ghost_text = true },
})

cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = { { name = 'buffer' } },
})

cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({ { name = 'path' } }, { { name = 'cmdline' } }),
})
