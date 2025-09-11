----- Tab-like Buffer UI: bufferline.nvim -----

return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
        mode = "buffers",          ----- show open buffers (not tabs)
        numbers = "none",
        diagnostics = "nvim_lsp",  ----- show LSP errors/warnings per buffer
        separator_style = "slant", ----- nice slanted look
        show_buffer_close_icons = true,
        show_close_icon = false,
        always_show_bufferline = true,
          offsets = {
          { filetype = "NvimTree", text = "File Explorer", padding = 1 },
        },
      },
    })

    ----- Keymaps: Quick buffer switching
    vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
    vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
    vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Close buffer" })

    ----- Jump directly to buffers 1–9
    for i = 1, 9 do
      vim.keymap.set("n", "<leader>" .. i, "<cmd>BufferLineGoToBuffer " .. i .. "<cr>",
          { desc = "Go to buffer " .. i })
    end 
  end,
}

