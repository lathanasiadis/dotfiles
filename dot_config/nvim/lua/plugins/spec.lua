return {
    {
        'maxmx03/solarized.nvim',
        lazy = false,
        priority = 1000,
        ---@type solarized.config
        opts = {},
        config = function(_, opts)
            vim.o.termguicolors = true
            vim.o.background = 'dark'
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
                }
            }
        },
        dependencies = {
            'nvim-neorg/tree-sitter-norg',
            'nvim-neorg/tree-sitter-norg-meta',
        }
    },
    --    {
        -- "jake-stewart/multicursor.nvim",
        -- branch = "1.0",
        -- config = function()
            --     local mc = require("multicursor-nvim")
            --     mc.setup()
            --
            --     local set = vim.keymap.set
            --
            --     set({"n", "x"}, "<C-A-up>", function() mc.lineAddCursor(-1) end)
            --     set({"n", "x"}, "<C-A-down>", function() mc.lineAddCursor(1) end)
            --
            --     mc.addKeymapLayer(function(layerSet)
                --
                -- 	-- Select a different cursor as the main one.
                -- 	layerSet({"n", "x"}, "<left>", mc.prevCursor)
                -- 	layerSet({"n", "x"}, "<right>", mc.nextCursor)
                --
                -- 	-- Delete the main cursor.
                -- 	layerSet({"n", "x"}, "<leader>x", mc.deleteCursor)
                --
                -- 	-- Enable and clear cursors using escape.
                -- 	layerSet("n", "<esc>", function()
                    -- 	    if not mc.cursorsEnabled() then
                    -- 		mc.enableCursors()
                    -- 	    else
                    -- 		mc.clearCursors()
                    -- 	    end
                    -- 	end)
                    --     end)
                    -- end
                    --    },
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
