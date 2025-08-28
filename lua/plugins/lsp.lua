return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      -- Secara otomatis menginstall & setup LSP server
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",

      -- Berguna untuk melihat info LSP, progress, dll.
      { "j-hui/fidget.nvim", opts = {} },

      -- Plugin tambahan untuk UI LSP yang lebih baik
      { "folke/neodev.nvim", opts = {} },
    },
    config = function()
      -- Fungsi ini akan dijalankan setiap kali LSP client terhubung ke buffer.
      -- Di sinilah kita mendefinisikan keymaps spesifik untuk LSP.
      local on_attach = function(client, bufnr)
        -- Pesan singkat untuk konfirmasi LSP aktif
        vim.notify("LSP attached: " .. client.name)
      end

      -- Dapatkan capabilities dari nvim-cmp
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Setup mason
      require("mason").setup()

      -- Setup mason-lspconfig untuk menjembatani dengan lspconfig
      require("mason-lspconfig").setup({
        -- Pastikan server-server ini terinstall
        ensure_installed = {
          "pyright",
          "texlab",
          "lua_ls",
          "tsserver",
          "html",
          "cssls",
          "emmet_ls",
        },
        -- Konfigurasi bagaimana setiap server akan di-setup
        handlers = {
          -- Handler default untuk server yang tidak punya konfigurasi khusus
          function(server_name)
            require("lspconfig")[server_name].setup({
              on_attach = on_attach,
              capabilities = capabilities,
            })
          end,

          -- Konfigurasi khusus untuk lua_ls
          ["lua_ls"] = function()
            require("lspconfig").lua_ls.setup({
              on_attach = on_attach,
              capabilities = capabilities,
              settings = {
                Lua = {
                  diagnostics = {
                    -- Memberitahu lua_ls tentang global 'vim'
                    globals = { "vim" },
                  },
                },
              },
            })
          end,
        },
      })
    end,
  },
}

