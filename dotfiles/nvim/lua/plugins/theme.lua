return {
    {
        'ribru17/bamboo.nvim',
        priority = 1000,
        config = function()
            require('bamboo').setup({
                lualine = {
                    transparent = true,
                },
                style = 'vulgaris',
                transparent = true,
            })
            -- require('bamboo').load()
        end,
    },
    -- {
    --     'catppuccin/nvim',
    --     name = 'catppuccin',
    --     config = function()
    --         require('catppuccin').setup({
    --             flavour = 'mocha',
    --             transparent_background = true,
    --             no_italic = true,
    --             integrations = {
    --                 harpoon = true,
    --                 indent_blankline = {
    --                     enabled = true,
    --                 },
    --                 markdown = true,
    --                 mini = {
    --                     enabled = true,
    --                 },
    --                 treesitter = true,
    --             },
    --         })
    --         vim.cmd.colorscheme 'catppuccin-mocha'
    --     end
    -- },
    -- {
    --     'eddyekofo94/gruvbox-flat.nvim',
    --     -- enabled = true,
    --     config = function()
    --         vim.g.gruvbox_transparent = true
    --         vim.cmd([[colorscheme gruvbox-flat]])
    --     end,
    -- },
    -- {
    --     'sainnhe/everforest',
    --     config = function()
    --         vim.cmd.colorscheme 'everforest'
    --     end
    -- },
    -- {
    --     'rebelot/kanagawa.nvim',
    --     config = function()
    --         require('kanagawa').setup({
    --             transparent = true,
    --         })
    --     end
    -- },
    -- -- This one is really nice, but need to investigate options for transparent background.
    -- { 'jacoborus/tender.vim' },
    -- {
    --     'bluz71/vim-moonfly-colors',
    --     config = function()
    --         vim.g.moonflyTransparent = true
    --     end,
    -- },
    {
    	"rose-pine/neovim",
	    name = "rose-pine",
	    config = function()
            require("rose-pine").setup({
            variant = "auto", -- auto, main, moon, or dawn
            dark_variant = "main", -- main, moon, or dawn
            dim_inactive_windows = false,
            extend_background_behind_borders = true,

            enable = {
                terminal = true,
                legacy_highlights = true, -- Improve compatibility for previous versions of Neovim
                migrations = true, -- Handle deprecated options automatically
            },

            styles = {
                bold = true,
                italic = true,
                transparency = true,
            },

            groups = {
                border = "muted",
                link = "iris",
                panel = "surface",

                error = "love",
                hint = "iris",
                info = "foam",
                note = "pine",
                todo = "rose",
                warn = "gold",

                git_add = "foam",
                git_change = "rose",
                git_delete = "love",
                git_dirty = "rose",
                git_ignore = "muted",
                git_merge = "iris",
                git_rename = "pine",
                git_stage = "iris",
                git_text = "rose",
                git_untracked = "subtle",

                h1 = "iris",
                h2 = "foam",
                h3 = "rose",
                h4 = "gold",
                h5 = "pine",
                h6 = "foam",
            },

            palette = {
                -- Override the builtin palette per variant
                -- moon = {
                --     base = '#18191a',
                --     overlay = '#363738',
                -- },
            },

            highlight_groups = {
                -- Comment = { fg = "foam" },
                -- VertSplit = { fg = "muted", bg = "muted" },
            },

            before_highlight = function(group, highlight, palette)
                -- Disable all undercurls
                -- if highlight.undercurl then
                --     highlight.undercurl = false
                -- end
                --
                -- Change palette colour
                -- if highlight.fg == palette.pine then
                --     highlight.fg = palette.foam
                -- end
            end,
        })

        vim.cmd("colorscheme rose-pine")
        -- vim.cmd("colorscheme rose-pine-main")
        -- vim.cmd("colorscheme rose-pine-moon")
        end
    },
}
