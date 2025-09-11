local M = {} -- module table to export functions

-- Expand ~ into full $HOME path
local function expand_path(path)
  if path:sub(1, 1) == "~" then
    return os.getenv("HOME") .. path:sub(2)
  end
  return path
end

-- Helper to center floating window
local function center_in(outer, inner)
  return (outer - inner) / 2
end

-- Floating window config: width = 80% screen or max 64, height = 80% screen or max 32
local function win_config()
  local width = math.min(math.floor(vim.o.columns * 0.8), 64)
  local height = math.min(math.floor(vim.o.lines * 0.8), 32)
  return {
    relative = "editor",                          -- position relative to whole editor
    width = width,
    height = height,
    col = center_in(vim.o.columns, width),        -- horizontally centered
    row = center_in(vim.o.lines, height),         -- vertically centered
    border = "single"                             -- single line border
  }
end

-- Core logic: open a target file in floating window
local function open_floating_file(target_file)
  local expanded_path = expand_path(target_file)

  -- If file doesn’t exist → warn user
  if vim.fn.filereadable(expanded_path) == 0 then
    vim.notify("todo file does not exist at directory: " .. expanded_path, vim.log.levels.ERROR)
    return
  end

  -- Get buffer number (open new if needed)
  local buf = vim.fn.bufnr(expanded_path, true)

  -- Don’t create swapfiles for this buffer
  vim.bo[buf].swapfile = false

  -- Open floating window
  local win = vim.api.nvim_open_win(buf, true, win_config())

  -- Map "q" inside this buffer to close it safely
  vim.api.nvim_buf_set_keymap(buf, "n", "q", "", {
    noremap = true,
    silent = true,
    callback = function()
      if vim.api.nvim_get_option_value("modified", { buf = buf }) then
        vim.notify("save your changes pls", vim.log.levels.WARN) -- block quit if unsaved
      else
        vim.api.nvim_win_close(0, true) -- close window
      end
    end
  })
end

-- Register user command :Td to open floating todo file
local function setup_user_commands(opts)
  local target_file = opts.target_file or "todo.md"
  vim.api.nvim_create_user_command("Td", function()
    open_floating_file(target_file)
  end, {})
end

-- Public setup function
M.setup = function(opts)
  setup_user_commands(opts)
end

return M

