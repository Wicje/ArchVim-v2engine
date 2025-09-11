----- Quick File Navigation: harpoon -----
----- Jump between frequently used files

return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2", -- v2 is faster and cleaner
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local harpoon = require("harpoon")

    harpoon:setup()

    ----- Keymaps
    vim.keymap.set("n", "<leader>a", function() harpoon:list():append() end,
      { desc = "Harpoon: Add file" })
    vim.keymap.set("n", "<leader>h", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end,
      { desc = "Harpoon: Toggle menu" })

    -- Direct jumps (1–4)
    vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end)
    vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end)
    vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end)
    vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end)
  end,
}

