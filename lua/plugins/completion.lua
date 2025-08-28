return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      -- Snippet engine
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",

      -- Sumber completion
      "hrsh7th/cmp-nvim-lsp", -- untuk LSP
      "hrsh7th/cmp-buffer",   -- untuk teks di buffer saat ini
      "hrsh7th/cmp-path",     -- untuk path file
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        -- Keymaps untuk navigasi menu completion
        mapping = cmp.mapping.preset.insert({
          ["<C-k>"] = cmp.mapping.select_prev_item(),
          ["<C-j>"] = cmp.mapping.select_next_item(),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Tekan Enter untuk menerima suggestion
        }),
        -- Sumber yang akan digunakan nvim-cmp
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },
}

