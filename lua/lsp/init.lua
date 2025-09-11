-- lua/lsp/init.lua
-- Central entrypoint for LSP-related setup

-- Safely require your LSP plugin
local status, lsp = pcall(require, "plugins.lsp")
  if not status then
  vim.notify("Failed to load plugins.lsp", vim.log.levels.ERROR)
  return
end

-- Run the plugin setup if needed
-- (In my plugins/lsp.lua, the setup is handled by Lazy.nvim automatically,
--  so usually i don't need to call anything here)

