vim.api.nvim_create_autocmd('BufReadPost', {
  group = vim.api.nvim_create_augroup('SetupMisc', { clear = true }),
  once = true,
  callback = function()
    vim.pack.add {
      'https://github.com/nvim-mini/mini.ai',
      'https://github.com/nvim-mini/mini.pairs',
      'https://github.com/nvim-mini/mini.surround',
      'https://github.com/nvim-mini/mini.splitjoin',
    }

    -- misc
    require('mini.ai').setup()
    require('mini.pairs').setup()
    require('mini.surround').setup()
    require('mini.splitjoin').setup()
  end,
})
