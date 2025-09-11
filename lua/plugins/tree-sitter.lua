-- lua/plugins/treesitter.lua
-- Syntax parsing, modern highlighting, indentation, folding

return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",

  config = function()
    require("nvim-treesitter.configs").setup({
      -- Make sure parsers are installed
      ensure_installed = {
        "lua", "rust", "typescript", "javascript",
        "python", "c", "java", "bash", "json", "yaml", "markdown"
      },

      sync_install = false, -- install asynchronously
      auto_install = true,  -- install missing parsers on buffer enter

      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false, -- no duplicate highlights
      },

      indent = { enable = true },

      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection    = "gnn", -- start selection
          node_incremental  = "grn", -- expand node
          scope_incremental = "grc", -- expand scope
          node_decremental  = "grm", -- shrink node
        },
      },

      -- Treesitter-powered folding
      fold = {
        enable = true,
      },
    })

    -- Make treesitter the default folding method
    vim.o.foldmethod = "expr"
    vim.o.foldexpr = "nvim_treesitter#foldexpr()"
  end,
}

