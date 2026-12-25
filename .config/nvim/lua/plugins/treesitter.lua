vim.api.nvim_create_autocmd('BufReadPost', {
  group = vim.api.nvim_create_augroup('Setup Treesitter', { clear = true }),
  once = true,
  callback = function()
    vim.pack.add {
      { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
    }
    require('nvim-treesitter').setup {
      install_dir = vim.fn.stdpath 'data' .. '/site',
    }
    require('nvim-treesitter')
      .install({
        'asm',
        'awk',
        'bash',
        'c',
        'make',
        'cpp',
        'css',
        'diff',
        'gitattributes',
        'gitcommit',
        'gitignore',
        'glsl',
        'go',
        'html',
        'json',
        'kdl',
        'llvm',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'ninja',
        'nix',
        'python',
        'query',
        'rust',
        'toml',
        'typst',
        'vim',
        'vimdoc',
        'yaml',
        'zig',
      })
      :wait(300000)
    -- highlight
    vim.api.nvim_create_autocmd('FileType', {
      pattern = { '<filetype>' },
      callback = function()
        vim.treesitter.start()
      end,
    })
  end,
})
