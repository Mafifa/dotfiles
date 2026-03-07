local keymap = vim.keymap.set
local opts = { silent = true }

-- Selección y guardado
keymap('n', '<C-a>', 'ggVG', { desc = 'Seleccionar todo el texto'})
keymap({'n', 'i'}, '<C-s>', '<Esc>:w<CR>')

-- Splits
keymap('n', '<Leader>v', ':vsplit<CR>', opts)
keymap('n', '<Leader>h', ':split<CR>', opts)

-- Bufferline (Tabs)
keymap('n', '<S-l>', ':BufferLineCycleNext<CR>', opts)
keymap('n', '<S-j>', ':BufferLineCyclePrev<CR>', opts)
keymap('n', '<Leader>x', ':bdelete<CR>', opts)

-- Nvim Tree
keymap('n', '<C-b>', ':NvimTreeToggle<CR>', opts)

-- Moverse con ijkl (T invertida)
keymap({'n', 'v', 'o'}, 'i', 'k', { noremap = true }) -- i arriba
keymap({'n', 'v', 'o'}, 'j', 'h', { noremap = true }) -- j izquierda
keymap({'n', 'v', 'o'}, 'k', 'j', { noremap = true }) -- k abajo
keymap({'n', 'v', 'o'}, 'l', 'l', { noremap = true }) -- l derecha (se mantiene)

-- Reasignar las funciones perdidas
keymap('n', 'h', 'i', { noremap = true }) -- h ahora es Insertar
keymap('n', 'H', 'I', { noremap = true }) -- H ahora es Insertar al inicio de línea
