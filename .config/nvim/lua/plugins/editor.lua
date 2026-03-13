-- Editor enhancement plugins

return {
    {
        "nvim-lua/plenary.nvim",
        lazy = true,
    },
    {
        "akinsho/toggleterm.nvim",
        branch = "main",
        config = function()
            require("toggleterm").setup({
                direction = "horizontal",
                float_opts = {
                    border = "curved",
                },
                on_open = function(term)
                    local tree_view = require("nvim-tree.view")
                    if tree_view.is_visible() and term.direction == "horizontal" then
                        local api = require("nvim-tree.api")
                        local width = vim.fn.winwidth(tree_view.get_winnr())
                        api.tree.toggle()
                        tree_view.View.width = width
                        api.tree.toggle(false, true)
                    end
                end,
            })

            function _G.set_terminal_keymaps()
                local opts = { buffer = 0 }
                vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)
                vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], opts)
            end

            vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")
        end,
    },
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("gitsigns").setup({
                signs = {
                    add = { text = "+" },
                    change = { text = "~" },
                    delete = { text = "_" },
                    topdelete = { text = "‾" },
                    changedelete = { text = "~" },
                },
                current_line_blame = true,
                current_line_blame_opts = {
                    virt_text = true,
                    virt_text_pos = "eol",
                },
            })
        end,
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        event = "VeryLazy",
        main = "ibl",
        opts = {
            indent = {
                char = "│",
            },
            scope = {
                enabled = true,
            },
        },
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        init = function()
            vim.o.timeout = true
            vim.o.timeoutlen = 300
        end,
        opts = {
            plugins = { spelling = true },
            win = {
                border = "rounded",
            },
        },
    },
    {
        "numToStr/Comment.nvim",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "JoosepAlviste/nvim-ts-context-commentstring",
        },
        config = function()
            require("Comment").setup({
                pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
            })
        end,
    },
    {
        "kylechui/nvim-surround",
        event = "VeryLazy",
        config = function()
            require("nvim-surround").setup({})
        end,
    },
    {
        "ggandor/leap.nvim",
        url = "https://codeberg.org/andyg/leap.nvim",
        event = "VeryLazy",
        keys = {
            { "s", "<Plug>(leap-forward)", mode = { "n", "x", "o" }, desc = "Leap Forward" },
            { "S", "<Plug>(leap-backward)", mode = { "n", "x", "o" }, desc = "Leap Backward" },
            { "gs", "<Plug>(leap-from-window)", mode = { "n", "x", "o" }, desc = "Leap from Window" },
        },
        config = function()
            require("leap").setup({})
        end,
    },
    {
        "nvim-telescope/telescope.nvim",
        branch = "0.1.x",
        cmd = "Telescope",
        dependencies = {
            "nvim-lua/plenary.nvim",
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build = "make",
                cond = function()
                    return vim.fn.executable("make") == 1
                end,
            },
        },
        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")

            telescope.setup({
                defaults = {
                    mappings = {
                        i = {
                            ["<C-u>"] = false,
                            ["<C-d>"] = false,
                        },
                    },
                },
            })

            pcall(telescope.load_extension, "fzf")

            vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find Files" })
            vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live Grep" })
            vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find Buffers" })
            vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help Tags" })
            vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "Recent Files" })
            vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = "Find Word Under Cursor" })
            vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Find Diagnostics" })
        end,
    },
}
