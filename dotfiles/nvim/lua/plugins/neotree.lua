return {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-tree/nvim-web-devicons',
        'MunifTanjim/nui.nvim',
    },
    enabled = false,
    config = function()
        require("neo-tree").setup({
            window = {
                position = "current",
            },
        })
        vim.keymap.set('n', '<leader>t', ':Neotree filesystem reveal right<CR>')
    end
}
