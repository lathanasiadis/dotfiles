return {
    {
        'maxmx03/solarized.nvim',
        lazy = false,
        priority = 1000,
        ---@type solarized.config
        opts = {},
        config = function(_, opts)
            vim.o.termguicolors = true
            vim.o.background = 'light'
            require('solarized').setup(opts)
            vim.cmd.colorscheme 'solarized'
        end,
    },
    {
        "BB223/redact_pass.nvim",
        opts = {
            -- ...
        }
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        lazy = false,
        build = ':TSUpdate',
        ensure_installed = {
            "vim",
            "bash",
            "markdown",
            "python",
            "lua",
            "clojure",
        }

    },
    {
        "nvim-neorg/neorg",
        lazy = false, -- Disable lazy loading as some `lazy.nvim` distributions set `lazy = true` by default
        version = "*", -- Pin Neorg to the latest stable release
        config = true,
        opts = {
            load = {
                ["core.defaults"] = {},
                ["core.export"] = {},
                ["core.summary"] = {},
                ["core.concealer"] = {
                    config = {
                        folds = true
                    }
                },
                ["core.dirman"] = {
                    config = {
                        workspaces = {
                            notes = "~/Documents/neorg"
                        },
                        default_workspace = "notes"
                    }
                },
                ["core.journal"] = {
                    config = {
                        strategy = "flat"
                    }
                },
            }
        },
        dependencies = {
            'nvim-neorg/tree-sitter-norg',
            'nvim-neorg/tree-sitter-norg-meta',
        }
    },
    {
        'nvim-orgmode/orgmode',
        -- event = 'VeryLazy',
        lazy = false,
        config = function()
            require('orgmode').setup({
                org_agenda_files = '~/Documents/orgfiles/**/*',
                org_default_notes_file = '~/Documents/orgfiles/refile.org',
                org_todo_keywords = {'TODO', 'DOING', '|', 'DONE'}
            })
            -- Experimental LSP support
            vim.lsp.enable('org')
        end,
    },
    {
        "Olical/conjure",
    },
    {
        "clojure-vim/vim-jack-in",
        dependencies = {
            "tpope/vim-dispatch",
            "radenling/vim-dispatch-neovim"
        },
    },
    {
        "eraserhd/parinfer-rust",
        build = "cargo build --release"
    },
}
