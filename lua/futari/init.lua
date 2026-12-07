local M = {}

function M.setup(opts)
  pcall(vim.api.nvim_del_augroup_by_name, 'FutariLazy')
  opts = opts or {}
  require('futari.pairs').setup(opts.pairs)
  require('futari.surround').setup(opts.surround)
  require('futari.tabout').setup(opts.tabout)
end

return M
