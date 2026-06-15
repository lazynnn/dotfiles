-- Treesitter: Syntax highlighting and incremental parsing
-- Uses Neovim 0.12+ built-in treesitter + nvim-treesitter for parser management

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = function()
            require("nvim-treesitter").install({
                "bash", "css", "html", "java", "javascript", "json",
                "lua", "python", "svelte", "toml", "typescript",
                "vim", "vimdoc", "yaml", "markdown", "markdown_inline",
                "latex",
            })
        end,
        config = function()
            vim.treesitter.language.register("markdown", "mdx")
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = { lookahead = true },
                move = { set_jumps = true },
            })

            local select = require("nvim-treesitter-textobjects.select")
            local move = require("nvim-treesitter-textobjects.move")
            local keymap = vim.keymap.set

            keymap({ "x", "o" }, "af", function() select.select_textobject("@function.outer", "textobjects") end, { desc = "Outer Function" })
            keymap({ "x", "o" }, "if", function() select.select_textobject("@function.inner", "textobjects") end, { desc = "Inner Function" })
            keymap({ "x", "o" }, "ac", function() select.select_textobject("@class.outer", "textobjects") end, { desc = "Outer Class" })
            keymap({ "x", "o" }, "ic", function() select.select_textobject("@class.inner", "textobjects") end, { desc = "Inner Class" })
            keymap({ "x", "o" }, "ia", function() select.select_textobject("@parameter.inner", "textobjects") end, { desc = "Inner Parameter" })
            keymap({ "x", "o" }, "aa", function() select.select_textobject("@parameter.outer", "textobjects") end, { desc = "Outer Parameter" })

            keymap({ "n", "x", "o" }, "]m", function() move.goto_next_start("@function.outer", "textobjects") end, { desc = "Next Function Start" })
            keymap({ "n", "x", "o" }, "]]", function() move.goto_next_start("@class.outer", "textobjects") end, { desc = "Next Class Start" })
            keymap({ "n", "x", "o" }, "]M", function() move.goto_next_end("@function.outer", "textobjects") end, { desc = "Next Function End" })
            keymap({ "n", "x", "o" }, "][", function() move.goto_next_end("@class.outer", "textobjects") end, { desc = "Next Class End" })
            keymap({ "n", "x", "o" }, "[m", function() move.goto_previous_start("@function.outer", "textobjects") end, { desc = "Prev Function Start" })
            keymap({ "n", "x", "o" }, "[[", function() move.goto_previous_start("@class.outer", "textobjects") end, { desc = "Prev Class Start" })
            keymap({ "n", "x", "o" }, "[M", function() move.goto_previous_end("@function.outer", "textobjects") end, { desc = "Prev Function End" })
            keymap({ "n", "x", "o" }, "[]", function() move.goto_previous_end("@class.outer", "textobjects") end, { desc = "Prev Class End" })
        end,
    },
    {
        "JoosepAlviste/nvim-ts-context-commentstring",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            require("ts_context_commentstring").setup({
                enable = true,
                enable_autocmd = false,
            })
        end,
    },
    {
        "windwp/nvim-ts-autotag",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            require("nvim-ts-autotag").setup({
                opts = { enable = true },
            })
        end,
    },
}
