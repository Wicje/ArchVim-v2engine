









##Archectecture

~/.config/nvim/
├── init.lua           -- Root entrypoint; loads core settings, keymaps, plugins, env
├── lua/
│   ├── core/          -- Core settings: options, keymaps, autocommands, basic init
│   │   ├── options.lua      -- All `vim.opt` settings
│   │   ├── keymaps.lua      -- All keybindings
│   │   ├── autocmds.lua     -- autocommands, filetype detection, events
│   │   └── init.lua         -- Loads options, keymaps, autocmds
│   │
│   ├── plugins/       -- All plugin specs (Lazy.nvim style)
│   │   ├── init.lua         -- Lazy.nvim entrypoint (imports all plugins)
│   │   ├── theme.lua        -- Colorscheme (Kanagawa, Gruvbox, etc.)
│   │   ├── nvim-tree.lua    -- File explorer plugin
│   │   ├── lualine.lua      -- Statusline plugin
│   │   ├── telescope.lua    -- Fuzzy finder
│   │   ├── gitsigns.lua     -- Git integration
│   │   ├── treesitter.lua   -- Syntax parsing
│   │   ├── cmp.lua           -- Autocompletion
│   │   ├── lsp.lua           -- Mason + LSP + CMP integration
│   │   ├── which-key.lua     -- Keybinding helper
│   │   ├── harpoon.lua       -- Fast navigation
│   │   ├── trouble.lua       -- Diagnostics helper
│   │   ├── auto-save.lua     -- Auto-save plugin
│   │   └── bufferline.lua    -- Bufferline/tabline
│   │
│   ├── lsp/           -- Optional LSP-specific config if needed
│   │   └── init.lua         -- Loader stub; requires `plugins.lsp`
│   │
│   ├── env/           -- Environment variables, custom functions, utils
│   │   └── init.lua         -- Example: floating file functions, helpers
│   │
│   └── init.lua       -- Loads everything in proper order: core -> plugins -> env

