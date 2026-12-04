-- lua/plugins/lspconfig.lua (uses the native Neovim 0.11+ LSP config API)

-- Buffer-local keymaps once a server attaches
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local function map(lhs, rhs)
      vim.keymap.set('n', lhs, rhs, { buffer = args.buf })
    end

    map('gd', vim.lsp.buf.definition)
    map('K', vim.lsp.buf.hover)
    map('gr', vim.lsp.buf.references)
    map('ds', vim.lsp.buf.document_symbol)
    map('<Leader>ca', vim.lsp.buf.code_action)
    map('<Leader>f', vim.lsp.buf.format)
  end,
})

-- Settings shared by every server
vim.lsp.config('*', {
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

local servers = {
  jdtls = {},
  pyright = {},
  ts_ls = {},
  clangd = {},
  lua_ls = {
    settings = { Lua = { diagnostics = { globals = { 'vim' } } } },
  },
  rust_analyzer = {
    settings = {
      ['rust-analyzer'] = {
        assist = { importGranularity = 'crate', importPrefix = 'by_self' },
        cargo = { loadOutDirsFromCheck = true },
        procMacro = { enable = true },
      },
    },
  },
}

for name, config in pairs(servers) do
  vim.lsp.config(name, config)
end
vim.lsp.enable(vim.tbl_keys(servers))
