local keymap = vim.keymap.set
local opts = { silent = true }

-- Selección y guardado
keymap('n', '<C-a>', 'ggVG', { desc = 'Seleccionar todo el texto'})
keymap({'n', 'i'}, '<C-s>', '<Esc>:w<CR>')

-- Splits
keymap('n', '<Leader>v', ':vsplit<CR>', opts)
keymap('n', '<Leader>h', ':split<CR>', opts)

-- Navegación de ventanas
keymap('n', '<C-Left>', '<C-w>h', opts)
keymap('n', '<C-Down>', '<C-w>j', opts)
keymap('n', '<C-Up>', '<C-w>k', opts)
keymap('n', '<C-Right>', '<C-w>l', opts)

-- Bufferline (Tabs)
keymap('n', '<S-l>', ':BufferLineCycleNext<CR>', opts)
keymap('n', '<S-h>', ':BufferLineCyclePrev<CR>', opts)
keymap('n', '<Leader>x', ':bdelete<CR>', opts)

-- Nvim Tree
keymap('n', '<C-b>', ':NvimTreeToggle<CR>', opts)


