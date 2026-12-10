-- futari.nvim - Zero-dep auto-pairs + surround + tabout
-- Surround loads immediately (Normal/Visual); pairs + tabout load on InsertEnter

if vim.g.loaded_futari then return end
vim.g.loaded_futari = true

require('futari.surround').setup()

vim.api.nvim_create_autocmd('InsertEnter', {
  group = vim.api.nvim_create_augroup('FutariLazy', { clear = true }),
  once = true,
  callback = function()
    require('futari.pairs').setup()
    require('futari.tabout').setup()
  end,
})