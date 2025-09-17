 -- plugins/init.lua
-- Central entrypoint for Lazy.nvim plugin specs

-- Bootstrap lazy.nvim if not installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Setup Lazy.nvim with your plugin specs
require("lazy").setup({
  -- Core plugins
  { import = "plugins.theme" },        -- Kanagawa or other themes  
  { import = "plugins.lsp" },          -- LSP + Mason configs
  { import = "plugins.explorer" },     --Nvinm tree
  { import = "plugins.tree-sitter" },  -- syntax + parsing
  { import = "plugins.statusline" },   -- UI enhancements (statusline, bufferline, etc.)
  { import = "plugins.finder" },       -- Telescope finder
  { import = "plugins.which-key" },    -- My Personal Power key
  { import = "plugins.cmp" },          -- Auto Completion
 -- { import = "plugins.todofloat" },    -- Float todo
 -- { import = "plugins.harpoon" },      -- Switch between buffer of large codebases
  { import = "plugins.auto-session" }, -- Contiune from Previous Session
  { import = "plugins.trouble-nvim" }, -- Diagnostic panel
--  { import = "plugins.bufferline" },   -- Buffer visuals
   { import = "plugins.coderunner" },   -- Code Runner
   { import = "plugins.vim-tmux-navigator" }, -- Tmux nav with vim
 -- { import = "plugins.git" },        -- git integration
--  { import = "plugins.editor" },     -- editing helpers (autopairs, comments, surround, etc.)
})

