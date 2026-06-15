-- Java LSP configuration: nvim-java with Spring Boot support and DAP debugging
-- Uses Neovim 0.11+ vim.lsp.config API

return {
    {
        "nvim-java/nvim-java",
        ft = "java",
        dependencies = {
            "nvim-java/lua-async",
            "nvim-java/nvim-java-core",
            "nvim-java/nvim-java-test",
            "nvim-java/nvim-java-dap",
            "MunifTanjim/nui.nvim",
            "neovim/nvim-lspconfig",
            "mfussenegger/nvim-dap",
        },
        config = function()
            require("java").setup()
            vim.lsp.config.jdtls = {}
            vim.lsp.enable("jdtls")
        end,
    },
    {
        "mfussenegger/nvim-dap",
        config = function()
            local dap = require("dap")
            vim.api.nvim_set_hl(0, "DapStoppedHl", { bold = true, fg = "Green", bg = "#1e1e1e" })
            vim.api.nvim_set_hl(0, "DapBreakpointHl", { bold = true, fg = "Red", bg = "#1e1e1e" })
            vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DapStoppedHl", linehl = "DapStoppedLine" })
            vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DapBreakpointHl" })
            vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DapBreakpointHl" })

            local keymap = vim.keymap.set
            keymap("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
            keymap("n", "<leader>dB", function()
                dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end, { desc = "Set Conditional Breakpoint" })
            keymap("n", "<leader>dr", dap.continue, { desc = "Continue Debugging" })
            keymap("n", "<leader>dO", dap.step_over, { desc = "Step Over" })
            keymap("n", "<leader>di", dap.step_into, { desc = "Step Into" })
            keymap("n", "<leader>do", dap.step_out, { desc = "Step Out" })
            keymap("n", "<leader>dR", dap.repl.open, { desc = "Open REPL" })
            keymap("n", "<leader>dl", dap.run_last, { desc = "Run Last Debug Config" })
        end,
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
        },
        config = function()
            local dapui = require("dapui")
            dapui.setup({
                layouts = {
                    {
                        elements = {
                            { id = "scopes", size = 0.25 },
                            { id = "breakpoints", size = 0.25 },
                            { id = "stacks", size = 0.25 },
                            { id = "watches", size = 0.25 },
                        },
                        size = 40,
                        position = "left",
                    },
                    {
                        elements = {
                            { id = "repl", size = 0.5 },
                            { id = "console", size = 0.5 },
                        },
                        size = 10,
                        position = "bottom",
                    },
                },
            })

            local dap = require("dap")
            dap.listeners.after.event_initialized["dapui_config"] = dapui.open
            dap.listeners.before.event_terminated["dapui_config"] = dapui.close
            dap.listeners.before.event_exited["dapui_config"] = dapui.close

            vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "Toggle DAP UI" })
        end,
    },
}
