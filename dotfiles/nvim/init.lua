require('config.vim-options')
require('config.keymaps')
require('config.lazy')
vim.opt.signcolumn = "yes"
vim.api.nvim_create_user_command('W', 'w', {})

