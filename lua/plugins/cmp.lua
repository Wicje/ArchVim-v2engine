-- lua/plugins/cmp.lua
-- CMP (Autocompletion) Setup

return {
    {
    "hrsh7th/nvim-cmp", -- Core completion engine
      dependencies = {
      "L3MON4D3/LuaSnip",            -- Snippet engine
      "saadparwaiz1/cmp_luasnip",    -- Snippet completions
      "hrsh7th/cmp-nvim-lsp",        -- LSP completion source
      "hrsh7th/cmp-buffer",          -- Buffer words
      "hrsh7th/cmp-path",            -- File system paths
      "hrsh7th/cmp-cmdline",         -- Command-line completion
      "rafamadriz/friendly-snippets" -- Big community snippet pack
    },
      config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      -- Load VSCode-style snippets from friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()

        cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },  
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(), -- Manual trigger
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirm
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),

          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
              end
            end, { "i", "s" }),
          }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        formatting = {
          format = function(entry, vim_item)
            -- Add icons (needs nvim-web-devicons or lspkind)
            vim_item.kind = string.format(" %s", vim_item.kind)
            return vim_item
          end,
        },
      })

      -- Command line completions
      cmp.setup.cmdline("/", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = { { name = "buffer" } },
      })

      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
      })
    end,
  },
}

