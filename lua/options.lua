local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.ignorecase = true
opt.smartcase = true
opt.clipboard = 'unnamedplus'
opt.cursorline = true
opt.hlsearch = true
opt.incsearch = true
opt.showcmd = true
opt.ruler = true


opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

opt.completeopt = {"menuone","noselect","popup"}


opt.termguicolors = true


vim.cmd.colorscheme('ron')
vim.cmd('highlight CursorLine guibg=#333333 gui=NONE')























