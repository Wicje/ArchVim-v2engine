-- lua/plugins/lsp.lua
-- LSP Setup (Mason + LSPConfig + CMP Integration)

return {
  {
    "williamboman/mason.nvim", -- Tool installer (LSP, DAP, Linters, Formatters)
    dependencies = {
      "williamboman/mason-lspconfig.nvim", -- Bridge Mason <-> LSPConfig
      "neovim/nvim-lspconfig",             -- Core LSP setup
      "hrsh7th/cmp-nvim-lsp",              -- Glue CMP + LSP
    },
    config = function()
      -- 1. Mason Setup
      require("mason").setup({
        ui = {
          border = "rounded",
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      })

      -- 2. Mason-LSPConfig Setup
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",        -- Lua
          "rust_analyzer", -- Rust
          "tsserver",      -- TypeScript / JS
          "clangd",        -- C / C++
          "jdtls",         -- Java
          "pyright",       -- Python
        },
        automatic_installation = true,
      })

      -- 3. Capabilities (so LSP works with nvim-cmp)
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- 4. Common on_attach (keymaps per buffer)
      local on_attach = function(_, bufnr)
        local opts = { noremap = true, silent = true, buffer = bufnr }
        local keymap = vim.keymap.set

        keymap("n", "gd", vim.lsp.buf.definition, opts)
        keymap("n", "K", vim.lsp.buf.hover, opts)
        keymap("n", "gi", vim.lsp.buf.implementation, opts)
        keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
        keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        keymap("n", "gr", vim.lsp.buf.references, opts)
        keymap("n", "[d", vim.diagnostic.goto_prev, opts)
        keymap("n", "]d", vim.diagnostic.goto_next, opts)
        keymap("n", "<leader>e", vim.diagnostic.open_float, opts)
        keymap("n", "<leader

