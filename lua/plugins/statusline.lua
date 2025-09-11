-- lua/plugins/lualine.lua
-- Statusline plugin with minimal + powerline aesthetics

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- for filetype icons

  config = function()
    require("lualine").setup({
      options = {
        theme = "auto",                      -- adapts to current colorscheme
        component_separators = "",           -- no separators inside sections
        section_separators = { left = "", right = "" }, -- rounded powerline look
        globalstatus = true,                 -- one statusline across all windows
        disabled_filetypes = { "NvimTree" }, -- don’t show lualine in file explorer
      },

      sections = {
        lualine_a = {
          { "mode", separator = { left = "" }, right_padding = 2 }, -- show mode (normal/insert)
        },
        lualine_b = { "filename", "branch" }, -- current file + git branch
        lualine_c = { "%=" },                 -- center empty (keeps it minimal)
        lualine_x = {},                       -- reserved for future plugins (like diff/lsp)
        lualine_y = { "filetype" },           -- file type (lua, js, md, etc.)
        lualine_z = {
          { "location", separator = { right = "" }, left_padding = 2 }, -- cursor position
        },
      },

      inactive_sections = {
        lualine_a = { "filename" }, -- only show filename in inactive windows
        lualine_b = {},
        lualine_c = {},
        lualine_x = {},
        lualine_y = {},
        lualine_z = { "location" },
      },

      extensions = { "nvim-tree", "lazy" }, -- adds support for sidebars/plugins
    })
  end,
}

