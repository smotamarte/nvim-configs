-- Treesitter parser installation (nvim-treesitter main branch) & native highlighting
-- Note: Neovim 0.13 bundles c, diff, lua, markdown, markdown_inline, query, vim, vimdoc.

local parsers = { 'java', 'javascript', 'python', 'rust' }

local missing = vim.tbl_filter(function(lang)
  return #vim.api.nvim_get_runtime_file('parser/' .. lang .. '.*', false) == 0
end, parsers)

if #missing > 0 then
  local ok, ts = pcall(require, 'nvim-treesitter')
  if ok and type(ts.install) == 'function' then
    ts.install(missing)
  end
end

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterHighlight', { clear = true }),
  desc = 'Start native Treesitter highlighting whenever a parser exists',
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})
