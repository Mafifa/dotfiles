-- ==========================================
-- 1. OPCIONES BÁSICAS
-- ==========================================
vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.mouse = 'a'
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"
vim.keymap.set('n', 'C-a', 'ggVG', { desc = 'Seleccionar todo el texto'})
-- TECLA LÍDER: Espacio (Fundamental para los atajos)
vim.g.mapleader = " "

-- ==========================================
-- 2. INSTALADOR DE PLUGINS (Lazy.nvim)
-- ==========================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ==========================================
-- 3. LISTA DE PLUGINS
-- ==========================================
require("lazy").setup({
  -- TERMINAL  
  {
    'akinsho/toggleterm.nvim',
    version = "*",
    config = function()
        require("toggleterm").setup({
            size = 20,
            open_mapping = [[<C-j>]], -- Aquí definimos Ctrl + j
            direction = 'horizontal', -- Se abre abajo como en VS Code
        })
    end
  },

  -- TEMA
  {     
     "folke/tokyonight.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      -- load the colorscheme here
      vim.cmd([[colorscheme tokyonight-night]])
    end
  },

  -- BARRA SUPERIOR (TABS ESTILO VSCODE)
  {
    'akinsho/bufferline.nvim',
    version = "*",
    dependencies = 'nvim-tree/nvim-web-devicons',
    config = function()
      require("bufferline").setup({
        options = {
            mode = "buffers", -- Muestra archivos abiertos, no tabs de vim
            numbers = "none",
            separator_style = "slant"
        }
      })
    end
  },

  -- BARRA INFERIOR
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
        require('lualine').setup({ options = { theme = 'onedark' } })
    end
  },

  -- EXPLORADOR DE ARCHIVOS
  {
      "nvim-tree/nvim-tree.lua",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      config = function()
          require("nvim-tree").setup({
              view = { width = 35, side = "right" },
              filters = { dotfiles = false },
          })
      end
  },

  -- BUSCADOR (TELESCOPE)
  {
    'nvim-telescope/telescope.nvim', tag = '0.1.5',
    dependencies = { 'nvim-lua/plenary.nvim' }
  },

  -- TREESITTER (SOLUCIÓN AL ERROR + LENGUAJES)
  {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      event = { "BufReadPre", "BufNewFile" }, -- Cargar solo al abrir un archivo, no al inicio
      config = function () 
        -- Protegemos la carga con un 'pcall' (protected call)
        local status_ok, configs = pcall(require, "nvim-treesitter.configs")
        if not status_ok then
            return -- Si falla, no hace nada y evita el error rojo
        end

        configs.setup({
            ensure_installed = { 
                "c", "lua", "vim", "vimdoc", "query", 
                "javascript", "html", "python", "css", 
                "rust", "typescript", "tsx", "json" 
            },
            highlight = { enable = true },
            indent = { enable = true },
        })
      end
  },
  -- LSP (AUTOCOMPLETADO Y LENGUAJES)
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  { "neovim/nvim-lspconfig" },
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "L3MON4D3/LuaSnip" }, 
  { "saadparwaiz1/cmp_luasnip" }, -- Snippets extra
})

-- ==========================================
-- 4. CONFIGURACIÓN DE ATAJOS (KEYMAPS)
-- ==========================================

local keymap = vim.keymap.set
local opts = { silent = true }

-- >> GESTIÓN DE PANTALLA (SPLITS) <<
-- Espacio + v -> Dividir verticalmente
keymap('n', '<Leader>v', ':vsplit<CR>', opts)
-- Espacio + h -> Dividir horizontalmente
keymap('n', '<Leader>h', ':split<CR>', opts)

-- >> NAVEGACIÓN ENTRE VENTANAS <<
-- Control + Flechas (o hjkl) para moverte entre paneles
keymap('n', '<C-Left>', '<C-w>h', opts)
keymap('n', '<C-Down>', '<C-w>j', opts)
keymap('n', '<C-Up>', '<C-w>k', opts)
keymap('n', '<C-Right>', '<C-w>l', opts)

-- >> GESTIÓN DE TABS (BUFFERS) <<
-- Shift + l -> Siguiente Tab
keymap('n', '<S-l>', ':BufferLineCycleNext<CR>', opts)
-- Shift + h -> Tab Anterior
keymap('n', '<S-h>', ':BufferLineCyclePrev<CR>', opts)
-- Espacio + x -> Cerrar el Tab actual
keymap('n', '<Leader>x', ':bdelete<CR>', opts)

-- >> EXPLORADOR DE ARCHIVOS <<
keymap('n', '<C-b>', ':NvimTreeToggle<CR>', opts)

-- >> GUARDAR <<
keymap({'n', 'i'}, '<C-s>', '<Esc>:w<CR>')

-- ==========================================
-- 5. CONFIGURACIÓN DE LENGUAJES (LSP)
-- ==========================================
require("mason").setup()
require("mason-lspconfig").setup({
    -- AQUÍ AGREGAMOS LOS SERVIDORES PARA RUST, REACT, ETC
    ensure_installed = { 
        "lua_ls", 
        "ts_ls",        -- TypeScript / JavaScript / React
        "rust_analyzer", -- Rust
        "html",
        "cssls",
        "pyright"
    }
})

local cmp = require('cmp')

local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- Setup de servidores

-- 1. Definimos la configuración base (donde van tus capabilities)
local servers = { 'html', 'cssls', 'pyright', 'lua_ls' }

for _, server in ipairs(servers) do
  vim.lsp.config(server, {
    append_config = {
      capabilities = capabilities,
    },
  })
  
  -- 2. Activamos el servidor
  vim.lsp.enable(server)
end

-- Configuración para TypeScript (ts_ls)
vim.lsp.config('ts_ls', {
  append_config = {
    capabilities = capabilities,
  },
})
vim.lsp.enable('ts_ls')

-- Configuración para Rust (rust_analyzer) con Settings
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

-- Atajo para cerrar la terminal o moverme fuera de ella

function _G.set_terminal_keymaps()
  local opts = {buffer = 0}
  vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts) -- Esc para salir del modo escritura en terminal
  vim.keymap.set('t', '<C-j>', [[<Cmd>ToggleTerm<CR>]], opts) -- Ctrl+j también para cerrar
end

-- Solo aplicar estos atajos cuando la terminal esté abierta
vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
-- Configuración visual del menú de autocompletado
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
