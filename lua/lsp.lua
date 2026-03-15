-- lua/lsp.lua
local M = {}

local function on_attach(client, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set('n', 'gr', vim.lsp.buf.references,      opts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition,      opts)
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration,     opts)
  vim.keymap.set('n', 'gI', vim.lsp.buf.implementation,  opts)
  vim.keymap.set('n', 'ga', vim.lsp.buf.code_action,     opts)
  vim.keymap.set('n', 'K',  vim.lsp.buf.hover,           opts)
  vim.keymap.set('n', '[d', vim.diagnostic.goto_prev,    opts)
  vim.keymap.set('n', ']d', vim.diagnostic.goto_next,    opts)
  vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)
end

function M.setup()
  local capabilities = require('cmp_nvim_lsp').default_capabilities()

  -- TypeScript (旧 tsserver → 新 ts_ls)
  vim.lsp.config('ts_ls', {
    capabilities = capabilities,
    on_attach = on_attach,
  })
  vim.lsp.enable('ts_ls')

  -- PHP: intelephense
  vim.lsp.config('intelephense', {
    capabilities = capabilities,
    on_attach = on_attach,
  })
  vim.lsp.enable('intelephense')
end

return M
