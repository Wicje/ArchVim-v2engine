-- lua/plugins/nvim-tree.lua
-- Modern file explorer for Neovim

return {
  "nvim-tree/nvim-tree.lua",                        -- plugin source
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- file/folder icons

  config = function()
    require("nvim-tree").setup({
      view = {
        width = 30,          -- sidebar width
        side = "left",       -- open tree on the left side
        preserve_window_proportions = true,
      },
      renderer = {
        highlight_git = true, -- color git status
        root_folder_label = false,
        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
        },
      },
      filters = {
        dotfiles = false, -- show hidden files (set true to hide them)
        custom = { ".git" }, -- example: hide .git folder
      },
      git = {
        enable = true,      -- show git integration
        ignore = false,     -- don’t hide .gitignored files
      },
      actions = {
        open_file = {
          quit_on_open = false, -- keep tree open when opening files
          resize_window = true,
        },
      },
    })

    -- Keymaps
    local map = vim.keymap.set
    map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
    map("n", "<leader>o", ":NvimTreeFocus<CR>", { desc = "Focus file explorer" })
  end,
}

