----- AutoSave: automatically save files -----

return {
  "Pocco81/auto-save.nvim",
  config = function()
    require("auto-save").setup({
      enabled = true,         ----- turn it on
      execution_message = {   ----- show message on save
        message = function() return ("AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S")) end,
        dim = 0.18,
        cleaning_interval = 1000,
      },  
      trigger_events = { "InsertLeave", "TextChanged" }, ----- when to save
      condition = function(buf)
        local fn = vim.fn
        if fn.getbufvar(buf, "&modifiable") == 1 and fn.empty(fn.bufname(buf)) == 0 then
          return true -- save only modifiable + named buffers
          end
        return false
        end,
      })
    end,
}

