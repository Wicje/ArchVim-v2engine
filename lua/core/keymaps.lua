-- ===========================
-- Custom Key Mappings
-- ===========================

-- Make <Space> the leader key (set in options.lua already)
vim.g.mapleader = " "

-- ===== Center screen when jumping =====
vim.keymap.set("n", "n", "nzz", { desc = "Next search result (centered)" })    -- After "n", move to next search result and center screen
vim.keymap.set("n", "N", "Nzz", { desc = "Previous search result (centered)" })-- After "N", move to previous search result and center screen
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })-- Ctrl+d scrolls down half a page, then centers cursor
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })  -- Ctrl+u scrolls up half a page, then centers cursor
vim.keymap.set("n", "gg", "ggzz", { desc = "Go to first line (centered)" })    -- Jump to start of file, then center
vim.keymap.set("n", "G", "Gzz", { desc = "Go to last line (centered)" })       -- Jump to end of file, then center

-- ===== Splitting and resizing =====
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" }) -- Leader+sv → vertical split
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })-- Leader+sh → horizontal split
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })   -- Ctrl+↑ → increase height by 2 lines
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" }) -- Ctrl+↓ → decrease height by 2 lines
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease width" })-- Ctrl+← → shrink width by 2 columns
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase width" })-- Ctrl+→ → grow width by 2 columns

-- ===== Window navigation =====
vim.keymap.set("n", "<leader>h", "<C-w>h", { desc = "Move to left window" })   -- Leader+h → focus left split
vim.keymap.set("n", "<leader>l", "<C-w>l", { desc = "Move to right window" })  -- Leader+l → focus right split
vim.keymap.set("n", "<leader>j", "<C-w>j", { desc = "Move to bottom window" }) -- Leader+j → focus bottom split
vim.keymap.set("n", "<leader>k", "<C-w>k", { desc = "Move to top window" })    -- Leader+k → focus top split

-- ===== Move lines up/down =====
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { desc = "Move current line down" }) -- Alt+↓ → move line under cursor down
vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { desc = "Move current line up" })     -- Alt+↑ → move line under cursor up
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selected block up" }) -- Alt+↑ in visual → move block up
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selected block down" }) -- Alt+↓ in visual → move block down

-- ===== Indentation in visual mode =====
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and keep selection" })  -- < in visual → shift left, keep selection
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and keep selection" }) -- > in visual → shift right, keep selection

-- ===== Config editing =====
vim.keymap.set("n", "<leader>rc", ":e ~/.config/nvim/init.lua<CR>", { desc = "Open Neovim config" }) 
-- Leader+rc → quickly open init.lua for editing

-- ===== Copy file path =====
vim.keymap.set("n", "<leader>pa", function()
  local path = vim.fn.expand("%:p")   -- Get absolute path of current file
  vim.fn.setreg("+", path)            -- Copy it into system clipboard
  print("file:", path)                -- Print file path in command line
end, { desc = "Copy current file path to clipboard" })

-- ===== Auto-pairs for brackets/quotes =====
local function map_pair(open, close)
  vim.keymap.set("i", open, open .. close .. "<Left>", { noremap = true }) 
  -- When typing an opening char in insert mode, auto-insert closing char and move cursor left
end

map_pair("(", ")") -- Auto pair parentheses
map_pair("[", "]") -- Auto pair square brackets
map_pair("{", "}") -- Auto pair curly braces
map_pair('"', '"') -- Auto pair double quotes
map_pair("'", "'") -- Auto pair single quotes

