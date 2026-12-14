-- Native Neovim 0.13 insert-mode & command-line completion

-- Enable LSP-backed completion (doc popups, snippets, auto-imports, trigger chars)
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('NativeLspCompletion', { clear = true }),
  desc = 'Enable native LSP completion for capable servers',
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

-- Tab / Shift-Tab cycle the popup menu when visible, jump snippets if active, or insert Tab
vim.keymap.set({ 'i', 's' }, '<Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-n>'
  end
  if vim.snippet.active({ direction = 1 }) then
    vim.schedule(function()
      vim.snippet.jump(1)
    end)
    return ''
  end
  return '<Tab>'
end, { expr = true, silent = true, desc = 'Next completion item or snippet jump' })

vim.keymap.set({ 'i', 's' }, '<S-Tab>', function()
  if vim.fn.pumvisible() == 1 then
    return '<C-p>'
  end
  if vim.snippet.active({ direction = -1 }) then
    vim.schedule(function()
      vim.snippet.jump(-1)
    end)
    return ''
  end
  return '<S-Tab>'
end, { expr = true, silent = true, desc = 'Previous completion item or snippet jump' })

-- Enter confirms only an explicitly selected item; otherwise inserts a normal newline
vim.keymap.set('i', '<CR>', function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ 'selected' }).selected ~= -1 then
    return '<C-y>'
  end
  return '<CR>'
end, { expr = true, silent = true, desc = 'Confirm selected completion or newline' })

-- Manual completion trigger
vim.keymap.set('i', '<C-Space>', function()
  local clients = vim.lsp.get_clients({ bufnr = 0, method = 'textDocument/completion' })
  if #clients > 0 then
    vim.lsp.completion.get()
  else
    vim.api.nvim_feedkeys(vim.keycode('<C-n>'), 'n', false)
  end
end, { silent = true, desc = 'Trigger completion menu' })

-- Automatic command-line popup menu for `:`, `/`, and `?` (:help cmdline-autocompletion)
vim.api.nvim_create_autocmd('CmdlineChanged', {
  group = vim.api.nvim_create_augroup('NativeCmdlineCompletion', { clear = true }),
  pattern = { ':', '/', '?' },
  desc = 'Auto-trigger wildmenu popup on command line',
  callback = function()
    vim.fn.wildtrigger()
  end,
})

-- Preserve normal command history navigation on Up/Down while wildmenu popup is open
vim.keymap.set('c', '<Up>', function()
  return vim.fn.wildmenumode() == 1 and '<C-e><Up>' or '<Up>'
end, { expr = true, desc = 'Previous command history item' })

vim.keymap.set('c', '<Down>', function()
  return vim.fn.wildmenumode() == 1 and '<C-e><Down>' or '<Down>'
end, { expr = true, desc = 'Next command history item' })
