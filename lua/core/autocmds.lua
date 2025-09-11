-- Autocommands

-- File type associations
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.shtml"},
  callback = function()
    vim.bo.filetype = "html"
  end,
})

