vim.pack.add {
  'https://github.com/folke/snacks.nvim',
}
-- snacks
local logo = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]]
require('snacks').setup {
  dashboard = {
    enabled = true,
    sections = {
      { section = 'header' },
      { section = 'keys', gap = 1, padding = 1 },
    },
    preset = {
      header = logo,
      keys = {
        { icon = ' ', key = 'f', desc = 'Find File', action = ':lua Snacks.picker.smart()' },
        { icon = ' ', key = 'o', desc = 'Recent Files', action = ':lua Snacks.picker.recent()' },
        { icon = ' ', key = 'n', desc = 'New File', action = ':enew' },
        { icon = ' ', key = 'q', desc = 'Quit', action = ':qa' },
      },
    },
  },
  explorer = {},
  picker = {
    sources = {
      explorer = {
        win = {
          list = {
            keys = {},
          },
        },
        layout = {
          layout = {
            width = 30,
          },
        },
      },
    },
  },
  notifier = { enabled = true },
  image = { doc = { enabled = false } },
}
