-- ===========================
-- General Neovim Options
-- ===========================

-- ===== Lines and columns =====
vim.opt.number = true              -- Show absolute line numbers on the left
vim.opt.relativenumber = true      -- Show relative line numbers (useful for motions like 5j, 3k)
vim.opt.cursorline = false         -- Don't highlight the line where the cursor is
vim.opt.scrolloff = 10             -- Keep 10 lines visible above/below cursor when scrolling
vim.opt.sidescrolloff = 10         -- Keep 10 columns visible left/right of cursor when scrolling horizontally
vim.opt.wrap = false               -- Disable line wrapping (long lines stay on one line)

-- ===== Indentation =====
vim.opt.tabstop = 2                -- A tab character shows up as 2 spaces
vim.opt.shiftwidth = 2             -- Indent size when using >> or << (2 spaces)
vim.opt.softtabstop = 2            -- Pressing Tab inserts 2 spaces
vim.opt.expandtab = true           -- Convert Tab keypress into spaces
vim.opt.smartindent = true         -- Smart auto-indentation for new lines
vim.opt.autoindent = true          -- Copy the indentation from the previous line

-- ===== Search =====
vim.opt.ignorecase = true          -- Case-insensitive search by default
vim.opt.smartcase = true           -- Case-sensitive if search pattern has uppercase letters
vim.opt.hlsearch = false           -- Don’t highlight all search matches (keeps screen clean)
vim.opt.incsearch = true           -- Show search matches while typing the pattern

-- ===== Visual =====
vim.opt.termguicolors = true       -- Enable 24-bit true color in terminal
vim.opt.signcolumn = "yes"         -- Always show the sign column (for git/diff/lsp markers)
vim.opt.showmatch = true           -- Briefly jump to matching bracket when cursor is on one
vim.opt.showmode = true            -- Show current mode (INSERT, VISUAL, etc.) on the command line

-- ===== File handling =====
vim.opt.backup = false             -- Don’t keep a backup file when saving
vim.opt.writebackup = false        -- Don’t write a backup before overwriting a file
vim.opt.swapfile = false           -- Don’t create swap file

