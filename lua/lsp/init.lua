require("mason-lspconfig").setup({
  ensure_installed = {
    "gopls",
    "rust_analyzer",
    "clangd",
    "tsserver",
    "pyright",
    "lua_ls",
    "bashls",
  },
})

