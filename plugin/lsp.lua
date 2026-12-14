-- Native LSP activation & supplementary mappings
-- Uses built-in Neovim 0.11+ defaults (:help lsp-defaults):
--   K (hover), gra (code action), grn (rename), grr (references),
--   gri (implementation), grt (type definition), grx (codelens),
--   gO (document symbols), <C-s> (insert signature help), gq (formatexpr)
-- Per-server overrides live in lsp/<server>.lua.

vim.lsp.enable({
  'clangd',
  'jdtls',
  'lua_ls',
  'pyright',
  'rust_analyzer',
  'ts_ls',
})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('LspKeymaps', { clear = true }),
  desc = 'Buffer-local LSP keymaps supplementing built-in gr* defaults',
  callback = function(ev)
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {
      buffer = ev.buf,
      desc = 'LSP: go to definition',
    })
    vim.keymap.set('n', '<Leader>f', vim.lsp.buf.format, {
      buffer = ev.buf,
      desc = 'LSP: format buffer',
    })
  end,
})

vim.keymap.set('n', '<Leader>li', function()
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
    if type(cfg.cmd) == 'table' then
      info[#info + 1] = '  Command:  ' .. table.concat(cfg.cmd, ' ')
    end
    if cfg.filetypes then
      info[#info + 1] = '  Files:    ' .. table.concat(cfg.filetypes, ', ')
    end
  end
  vim.notify(table.concat(info, '\n'), vim.log.levels.INFO)
end, { silent = true, desc = 'LSP: list active clients for current buffer' })
