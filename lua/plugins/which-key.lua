-- lua/plugins/which-key.lua
-- Keybinding Helper: which-key.nvim
-- Shows a popup with available keymaps as you type

return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- lazy load (only when needed)
  config = function()
    local wk = require("which-key")

    -- 1. Setup (you can tweak window, icons, layout later if you want)
    wk.setup({
      plugins = {
        spelling = true, -- show spelling suggestions
      },
      window = {
        border = "rounded", -- rounded border for the popup
      },
    })

    -- 2. Register leader mappings with group names
    wk.register({
      f = { name = "Find" },     -- telescope / search
      g = { name = "Git" },      -- git actions
      l = { name = "LSP" },      -- language server
      t = { name = "Terminal" }, -- terminal toggles
      p = { name = "Plugins" },  -- lazy.nvim, package management
    }, { prefix = "<leader>" })
  end,
}

