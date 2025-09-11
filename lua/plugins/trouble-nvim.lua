----- Diagnostics List: trouble.nvim -----
----- Shows LSP errors, warnings, TODOs in a quick panel

return {
  "folke/trouble.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("trouble").setup({})

    ----- Keymaps
    vim.keymap.set("n", "<leader>xx", "<cmd>TroubleToggle<cr>",
      { desc = "Trouble: Toggle diagnostics" })
    vim.keymap.set("n", "<leader>xw", "<cmd>TroubleToggle workspace_diagnostics<cr>",
      { desc = "Trouble: Workspace diagnostics" })
    vim.keymap.set("n", "<leader>xd", "<cmd>TroubleToggle document_diagnostics<cr>",
      { desc = "Trouble: Document diagnostics" })
    vim.keymap.set("n", "<leader>xl", "<cmd>TroubleToggle loclist<cr>",
      { desc = "Trouble: Location list" })
    vim.keymap.set("n", "<leader>xq", "<cmd>TroubleToggle quickfix<cr>",
      { desc = "Trouble: Quickfix list" })
  end,
}

