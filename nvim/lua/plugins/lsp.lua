-- ~/.config/nvim/lua/plugins/lsp.lua
return {
  -- Mason para gestionar la instalación de binarios
  { "williamboman/mason.nvim", config = true },
  { "williamboman/mason-lspconfig.nvim" },

  -- LSP y Autocompletado
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "hrsh7th/nvim-cmp",
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      -- 1. Setup de Mason
      require("mason-lspconfig").setup({
        ensure_installed = { 
          "lua_ls", "ts_ls", "rust_analyzer", "html", "cssls", "pyright" 
        }
      })

      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- 2. Configuración usando la NUEVA sintaxis vim.lsp.config (v0.11+)
      
      -- Servidores genéricos
      local servers = { 'html', 'cssls', 'pyright', 'lua_ls' }
      for _, server in ipairs(servers) do
        vim.lsp.config(server, {
          append_config = {
            capabilities = capabilities,
          },
        })
        vim.lsp.enable(server)
      end

      -- Configuración para TypeScript (ts_ls)
      vim.lsp.config('ts_ls', {
        append_config = {
          capabilities = capabilities,
        },
      })
      vim.lsp.enable('ts_ls')

      -- Configuración para Rust con Settings (clippy)
      vim.lsp.config('rust_analyzer', {
        append_config = {
          capabilities = capabilities,
          settings = {
            ['rust-analyzer'] = {
              checkOnSave = { command = "clippy" }
            }
          },
        }
      })
      vim.lsp.enable('rust_analyzer')

      -- 3. Configuración visual del menú de autocompletado (CMP)
      local cmp = require('cmp')
      cmp.setup({
        snippet = {
          expand = function(args)
            require('luasnip').lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          ['<Tab>'] = cmp.mapping.select_next_item(),
          ['<S-Tab>'] = cmp.mapping.select_prev_item(),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
        })
      })
    end
  }
}
