return {
    {
        'nvim-telescope/telescope-fzf-native.nvim',
        build = 'make'
    },
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.5',
        dependencies = {
            'nvim-lua/plenary.nvim',
        },
        config = function()
            local builtin = require('telescope.builtin')
            local function live_grep_smart()
                if vim.fn.mode() == 'v' or vim.fn.mode() == 'V' then
                    local old_reg = vim.fn.getreg('"')
                    local old_reg_type = vim.fn.getregtype('"')
                    vim.cmd('noau normal! "vy"')
                    local selection = vim.fn.getreg('"')
                    vim.fn.setreg('"', old_reg, old_reg_type)
                    builtin.live_grep({ default_text = selection })
                else
                    builtin.live_grep()
                end
            end
            vim.keymap.set('n', '<C-p>', builtin.find_files, {})
            vim.keymap.set({ 'n', 'v' }, '<C-f>', live_grep_smart, {})
            vim.keymap.set('n', '<C-s>', builtin.lsp_document_symbols, {})
            vim.keymap.set('n', '<leader><Tab>', builtin.buffers, {})
            vim.keymap.set('n', '<C-n>', builtin.lsp_references, {})
        end
    },
    {
        'nvim-telescope/telescope-ui-select.nvim',
        config = function()
            require('telescope').setup({
                extensions = {
                    ['ui-select'] = {
                        require('telescope.themes').get_dropdown {
                        }
                    }
                },
                defaults = {
                    file_ignore_patterns = {
                        'node_modules',
                        'package%-lock%.json',
                    },
                },
            })
            require('telescope').load_extension('ui-select')
        end
    },
}
