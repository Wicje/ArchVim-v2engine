local M = {}

M.setup = function(capabilities, on_attach)
    require("lspconfig").ts_ls.setup({
    capabilities = capabilities,
    on_attach = on_attach,
  })
end

return M

