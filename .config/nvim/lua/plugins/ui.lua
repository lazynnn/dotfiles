-- UI plugins: statusline, bufferline, file explorer, devicons

return {
    {
        "nvim-tree/nvim-web-devicons",
        lazy = true,
        config = function()
            require("nvim-web-devicons").setup({
                default = true,
            })
        end,
    },
    {
        "nvim-lualine/lualine.nvim",
        event = "VimEnter",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    icons_enabled = false,
                    theme = "iceberg_dark",
                    component_separators = { left = "|", right = "|" },
                    section_separators = { left = "|", right = "|" },
                },
                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "branch", "diff", "diagnostics" },
                    lualine_c = { { "filename", path = 1 } },
                    lualine_x = { "encoding", "fileformat", "filetype" },
                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })
        end,
    },
    {
        "akinsho/bufferline.nvim",
        branch = "main",
        event = "VeryLazy",
        keys = {
            { "<C-p>", "<cmd>BufferLinePick<CR>", mode = { "n", "v", "i" }, desc = "Pick Buffer" },
            { "<C-o>", "<cmd>BufferLinePickClose<CR>", mode = { "n", "v", "i" }, desc = "Pick & Close Buffer" },
            { "<leader>bc", "<cmd>BufferLinePickClose<CR>", desc = "Close Buffer" },
            { "<leader>bP", "<cmd>BufferLineTogglePin<CR>", desc = "Pin/Unpin Buffer" },
            { "<leader>bD", "<cmd>BufferLineSortByDirectory<CR>", desc = "Sort by Directory" },
            { "<leader>bL", "<cmd>BufferLineSortByExtension<CR>", desc = "Sort by Extension" },
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            vim.opt.termguicolors = true
            require("bufferline").setup({
                options = {
                    mode = "buffers",
                    offsets = {
                        {
                            filetype = "NvimTree",
                            text = "File Explorer",
                            text_align = "center",
                            separator = true,
                        },
                    },
                    diagnostics = "nvim_lsp",
                    diagnostics_indicator = function(count, level)
                        local icon = level:match("error") and " " or " "
                        return " " .. icon .. count
                    end,
                },
            })
        end,
    },
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("nvim-tree").setup({
                hijack_netrw = true,
                sort_by = "case_sensitive",
                view = {
                    width = 30,
                },
                renderer = {
                    group_empty = true,
                    indent_markers = {
                        enable = true,
                    },
                },
                filters = {
                    dotfiles = false,
                },
                git = {
                    ignore = false,
                },
            })

            local tree_api = require("nvim-tree.api")
            local keymap = vim.keymap.set
            keymap({ "n", "v", "i" }, "<C-n>", function()
                tree_api.tree.toggle()
            end, { desc = "Toggle File Explorer" })
            keymap("n", "<leader>ef", function()
                tree_api.tree.focus()
            end, { noremap = true, silent = true, desc = "Focus File Explorer" })
            keymap("n", "<leader>ec", function()
                tree_api.tree.collapse_all()
            end, { noremap = true, silent = true, desc = "Collapse File Explorer" })
            keymap("n", "<leader>er", function()
                tree_api.tree.reload()
            end, { noremap = true, silent = true, desc = "Refresh File Explorer" })
        end,
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
        opts = {},
    },
    {
        "rcarriga/nvim-notify",
        event = "VeryLazy",
        config = function()
            require("notify").setup({
                background_colour = "#1e1e1e",
            })
            vim.notify = require("notify")
        end,
    },
}
