vim.g.mapleader = ' '

local key = vim.keymap

key.set('n' , '<leader>w', ':w<CR>', { desc = 'save file'})
key.set('n' , 'leader>q', ':q<CR>', { desc = 'close file'})


