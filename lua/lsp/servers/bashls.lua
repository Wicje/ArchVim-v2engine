local M = {}

M.setup = function(capabilities, on_attach)
  require("lspconfig").bashls.setup({
    capabilities = capabilities,
    on_attach = on_attach,
  })
end

return M

