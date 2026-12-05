vim.pack.add {
  'https://github.com/catppuccin/nvim',
  'https://github.com/nvim-lualine/lualine.nvim',
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/nvim-mini/mini.icons',
}

-- Catppuccin Theme
require('catppuccin').setup {
  flavour = 'mocha', -- latte, frappe, macchiato, mocha
  transparent_background = true,
  float = {
    solid = true,
    transparent = true,
  },
}
vim.cmd.colorscheme 'catppuccin'

-- Statusline
require('lualine').setup {}
