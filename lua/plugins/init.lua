-- plugins/init.lua
-- Central entrypoint for Lazy.nvim plugin specs

-- Bootstrap Lazy.nvim if not installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Define plugin specs
lazy.setup({
  -- Core plugins
  { import = "plugins.theme" }, -- your Kanagawa (or future themes)
  --{ import = "plugins.lsp" },        -- LSP + Mason configs
  --{ import = "plugins.treesitter" }, -- syntax + parsing
  --{ import = "plugins.ui" },         -- UI enhancements (statusline, bufferline, etc.)
 -- { import = "plugins.git" },        -- git integration
--  { import = "plugins.editor" },     -- editing helpers (autopairs, comments, surround, etc.)
})

