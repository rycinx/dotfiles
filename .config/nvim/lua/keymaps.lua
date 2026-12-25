vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('i', '<C-h>', '<Left>', { noremap = true, silent = true, desc = 'Move Left' })
vim.keymap.set('i', '<C-j>', '<Down>', { noremap = true, silent = true, desc = 'Move Down' })
vim.keymap.set('i', '<C-k>', '<Up>', { noremap = true, silent = true, desc = 'Move Up' })
vim.keymap.set('i', '<C-l>', '<Right>', { noremap = true, silent = true, desc = 'Move Right' })

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { noremap = true, silent = true, desc = 'Move Left' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { noremap = true, silent = true, desc = 'Move Down' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { noremap = true, silent = true, desc = 'Move Up' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { noremap = true, silent = true, desc = 'Move Right' })

vim.keymap.set('n', '<Esc>', function()
    vim.cmd 'nohlsearch'
    local ns = vim.api.nvim_create_namespace 'nvim.multicursor'
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { desc = 'Clear Highlight' })

vim.keymap.set('n', '<Leader>th', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle Inlay Hint' })

vim.keymap.set('n', '<Leader>ff', function()
    FzfLua.files()
end, { desc = 'Find Files' })
vim.keymap.set('n', '<Leader>fo', function()
    FzfLua.oldfiles()
end, { desc = 'Find Recent Files' })
vim.keymap.set('n', '<Leader>fw', function()
    FzfLua.grep()
end, { desc = 'Find File Content' })
vim.keymap.set('n', '<Leader>fm', function()
    FzfLua.marks()
end, { desc = 'Find Marks' })
vim.keymap.set('n', '<Leader>fk', function()
    FzfLua.keymaps()
end, { desc = 'Find Keymaps' })
vim.keymap.set('n', '<Leader>fh', function()
    FzfLua.helptags()
end, { desc = 'Find Help' })
vim.keymap.set('n', 'gd', function()
    FzfLua.lsp_definitions()
end, { desc = 'LSP definition' })
vim.keymap.set('n', 'gD', function()
    FzfLua.lsp_declarations()
end, { desc = 'LSP declaration' })
vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open Explorer' })
