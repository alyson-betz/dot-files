return {
    {
        'ribru17/bamboo.nvim',
        name = "bamboo",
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
    {
        'catppuccin/nvim',
        name = 'catppuccin',
        config = function()
            require('catppuccin').setup({
                flavour = 'mocha',
                transparent_background = true,
                no_italic = true,
                integrations = {
                    harpoon = true,
                    indent_blankline = {
                        enabled = true,
                    },
                    markdown = true,
                    mini = {
                        enabled = true,
                    },
                    treesitter = true,
                },
            })
            -- vim.cmd.colorscheme 'catppuccin-mocha'
        end
    },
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
    {
        'rebelot/kanagawa.nvim',
        config = function()
            require('kanagawa').setup({
                transparent = true,
            })
            vim.cmd.colorscheme 'kanagawa'
        end
    },
    -- -- This one is really nice, but need to investigate options for transparent background.
    -- { 'jacoborus/tender.vim' },
    -- {
    --     'bluz71/vim-moonfly-colors',
    --     config = function()
    --         vim.g.moonflyTransparent = true
    --     end,
    -- },
    {
        "scottmckendry/cyberdream.nvim",
        name = "cyberdream",
        lazy = false,
        priority = 1000,
        config = function()
            require("cyberdream").setup({
                -- Set light or dark variant
                variant = "default", -- use "light" for the light variant. Also accepts "auto" to set dark or light colors based on the current value of `vim.o.background`

                -- Enable transparent background
                transparent = false,

                -- Reduce the overall saturation of colours for a more muted look
                saturation = 1, -- accepts a value between 0 and 1. 0 will be fully desaturated (greyscale) and 1 will be the full color (default)

                -- Enable italics comments
                italic_comments = false,

                -- Replace all fillchars with ' ' for the ultimate clean look
                hide_fillchars = false,

                -- Apply a modern borderless look to pickers like Telescope, Snacks Picker & Fzf-Lua
                borderless_pickers = false,

                -- Set terminal colors used in `:terminal`
                terminal_colors = true,

                -- Improve start up time by caching highlights. Generate cache with :CyberdreamBuildCache and clear with :CyberdreamClearCache
                cache = false,

                -- Override highlight groups with your own colour values
                highlights = {
                    -- Highlight groups to override, adding new groups is also possible
                    -- See `:h highlight-groups` for a list of highlight groups or run `:hi` to see all groups and their current values

                    -- Example:
                    Comment = { fg = "#696969", bg = "NONE", italic = true },

                    -- More examples can be found in `lua/cyberdream/extensions/*.lua`
                },

                -- Override a highlight group entirely using the built-in colour palette
                overrides = function(colors) -- NOTE: This function nullifies the `highlights` option
                    -- Example:
                    return {
                        Comment = { fg = colors.green, bg = "NONE", italic = true },
                        ["@property"] = { fg = colors.magenta, bold = true },
                    }
                end,

                -- Override a color entirely
                colors = {
                    -- For a list of colors see `lua/cyberdream/colours.lua`
                    -- Example:
                    bg = "#000000",
                    green = "#00ff00",
                    magenta = "#ff00ff",
                },
            })
            -- vim.cmd("colorscheme cyberdream")
        end
    },
    {
    	"rose-pine/neovim",
	    name = "rose-pine",
	    config = function()
            require("rose-pine").setup({
            variant = "moon", -- auto, main, moon, or dawn
            dark_variant = "moon", -- main, moon, or dawn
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
        }
        )

        -- vim.cmd("colorscheme rose-pine")
        -- vim.cmd("colorscheme rose-pine-main")
        -- vim.cmd("colorscheme rose-pine-moon")
        end
    },
    { 
        "Mofiqul/dracula.nvim",
        name = "dracula",
        config = function()
           require("dracula").setup({
               -- customize dracula color palette
               colors = {
                 bg = "#282A36",
                 fg = "#F8F8F2",
                 selection = "#44475A",
                 comment = "#6272A4",
                 red = "#FF5555",
                 orange = "#FFB86C",
                 yellow = "#F1FA8C",
                 green = "#50fa7b",
                 purple = "#BD93F9",
                 cyan = "#8BE9FD",
                 pink = "#FF79C6",
                 bright_red = "#FF6E6E",
                 bright_green = "#69FF94",
                 bright_yellow = "#FFFFA5",
                 bright_blue = "#D6ACFF",
                 bright_magenta = "#FF92DF",
                 bright_cyan = "#A4FFFF",
                 bright_white = "#FFFFFF",
                 menu = "#21222C",
                 visual = "#3E4452",
                 gutter_fg = "#4B5263",
                 nontext = "#3B4048",
                 white = "#ABB2BF",
                 black = "#191A21",
               },
               -- show the '~' characters after the end of buffers
               show_end_of_buffer = true, -- default false
               -- use transparent background
               transparent_bg = true, -- default false
               -- set custom lualine background color
               lualine_bg_color = "#44475a", -- default nil
               -- set italic comment
               italic_comment = true, -- default false
               -- overrides the default highlights with table see `:h synIDattr`
               overrides = {},
               -- You can use overrides as table like this
               -- overrides = {
               --   NonText = { fg = "white" }, -- set NonText fg to white
               --
               --   NvimTreeIndentMarker = { link = "NonText" }, -- link to NonText highlight
               --   Nothing = {} -- clear highlight of Nothing
               -- },
               -- Or you can also use it like a function to get color from theme
               overrides = function (colors)
                 return {
               --     NonText = { fg = colors.white }, -- set NonText fg to white of theme
                     ["Function"] =  { fg =  colors.pink },
                 }
               end,

           } )
        -- vim.cmd("colorscheme dracula")
        end,
    },
}
