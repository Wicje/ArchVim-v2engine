-- lua/plugins/lsp.lua
-- LSP Setup (Mason + LSPConfig + CMP Integration)

      return {
          {
    "williamboman/mason.nvim",
        dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "neovim/nvim-lspconfig",
      "hrsh7th/cmp-nvim-lsp",
    },
            config = function()
      -- Initialize Mason first
      require("mason").setup()

      -- Setup servers
              require("mason-lspconfig").setup({
        ensure_installed = {
          "gopls",
          "rust_analyzer",
          "clangd",
          "ts_ls",
          "pyright",
          "lua_ls",
          "bashls",
          },
      })

      -- LSP capabilities for CMP
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Common on_attach for keymaps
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
      end   

      -- Setup each server with capabilities and on_attach
      local lspconfig = require("lspconfig")
      for _, server in ipairs({ "gopls", "rust_analyzer", "clangd", "ts_ls", "pyright", "lua_ls", "bashls" }) do
        lspconfig[server].setup({
          capabilities = capabilities,
          on_attach = on_attach,
        })
      end
    end,
  },
}
 
