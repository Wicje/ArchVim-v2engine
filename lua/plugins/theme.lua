-- Kanagawa Colorscheme (Lazy.nvim spec)
return {
  "rebelot/kanagawa.nvim", -- Plugin: Kanagawa colorscheme
  lazy = false,            -- load immediately at startup
  priority = 1000,         -- ensure it loads before all other UI plugins
  config = function()
    require("kanagawa").setup({
      -- Core theme settings
      compile = false,                  -- don’t precompile (set true for faster startup once config is stable)
      undercurl = true,                 -- show undercurls (used for diagnostics, etc.)
      commentStyle = { italic = true }, -- render comments italic
      keywordStyle = { italic = true }, -- render keywords italic
      statementStyle = { bold = true }, -- make control flow keywords bold
      transparent = false,              -- background: false = solid, true = transparent
      dimInactive = false,              -- don’t dim inactive windows
      terminalColors = true,            -- sync terminal colors with theme

      -- Optional overrides
      colors = {
        palette = {}, -- leave empty → use default Kanagawa palette
        theme = { wave = {}, lotus = {}, dragon = {}, all = {} }, -- placeholders for custom overrides
      },

      -- Highlight group overrides (fine-tuning look & feel)
      overrides = function(colors)
        local theme = colors.theme
        local c = require("kanagawa.lib.color")

        -- Helper: softer background blend for diagnostics
        local function makeDiagnosticColor(color)
          return {
            fg = color,
            bg = c(color):blend(theme.ui.bg, 0.95):to_hex(),
          }
        end

        return {
          -- Popup menu (completion menus, etc.)
          Pmenu      = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 },
          PmenuSel   = { fg = "NONE", bg = theme.ui.bg_p2 },
          PmenuSbar  = { bg = theme.ui.bg_m1 },
          PmenuThumb = { bg = theme.ui.bg_p2 },

          -- Diagnostics (with soft backgrounds)
          DiagnosticVirtualTextHint  = makeDiagnosticColor(theme.diag.hint),
          DiagnosticVirtualTextInfo  = makeDiagnosticColor(theme.diag.info),
          DiagnosticVirtualTextWarn  = makeDiagnosticColor(theme.diag.warning),
          DiagnosticVirtualTextError = makeDiagnosticColor(theme.diag.error),
        }
      end,

      -- Default variant
      theme = "wave", -- options: "wave" | "dragon" | "lotus"
      background = {
        dark = "wave",   -- use "wave" when :set background=dark
        light = "lotus", -- use "lotus" when :set background=light
      },
    })

    -- Apply theme immediately
    vim.cmd.colorscheme("kanagawa")
  end,
}

