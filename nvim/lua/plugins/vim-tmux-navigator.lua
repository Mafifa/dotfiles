return {
  "christoomey/vim-tmux-navigator",
  cmd = {
    "TmuxNavigateLeft",
    "TmuxNavigateDown",
    "TmuxNavigateUp",
    "TmuxNavigateRight",
    "TmuxNavigatePrevious",
    "TmuxNavigatorProcessList",
  },
  -- ESTA ES LA PIEZA FALTANTE:
  -- Desactiva los mapeos por defecto (hjkl) ANTES de que el plugin cargue
  init = function()
    vim.g.tmux_navigator_no_mappings = 1
  end,
  keys = {
    -- Usar <cmd> en lugar de :<C-U> es la forma moderna y limpia en Lua
    { "<c-j>", "<cmd>TmuxNavigateLeft<cr>", desc = "Navegar Izquierda (Tmux)" },
    { "<c-k>", "<cmd>TmuxNavigateDown<cr>", desc = "Navegar Abajo (Tmux)" },
    { "<c-i>", "<cmd>TmuxNavigateUp<cr>", desc = "Navegar Arriba (Tmux)" },
    { "<c-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Navegar Derecha (Tmux)" },
    { "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>", desc = "Navegar Previo (Tmux)" },
  },
}
