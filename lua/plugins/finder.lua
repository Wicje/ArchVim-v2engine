-- lua/plugins/telescope.lua
-- Telescope: fuzzy finder for files, grep, buffers, help, etc.

return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x", -- lock to a stable release line
  dependencies = {
    "nvim-lua/plenary.nvim", -- Lua functions Telescope depends on
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- fast sorter (C implementation)
  },

  config = function()
    local telescope = require("telescope")

    telescope.setup({
      defaults = {
        layout_strategy = "horizontal",       -- horizontal split for results
        layout_config = { width = 0.9 },      -- occupy 90% of screen width
        sorting_strategy = "ascending",       -- prompt at top
        prompt_prefix = "   ",               -- search icon
        selection_caret = " ",              -- arrow for selected item
        path_display = { "truncate" },        -- shorten long paths smartly
      },
      pickers = {
        find_files = { hidden = true },       -- include dotfiles in file search
      },
    })

    -- Load fzf extension (if compiled successfully)
    pcall(telescope.load_extension, "fzf")

    -- Keymaps
    local builtin = require("telescope.builtin")
    local map = vim.keymap.set
    map("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
    map("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
    map("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })
    map("n", "<leader>fh", builtin.help_tags, { desc = "Find help" })
  end,
}

