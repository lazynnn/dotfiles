-- General LSP configuration and keymaps
-- Uses Neovim 0.11+ vim.lsp.config API

local border = "rounded"

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        local keymap = vim.keymap.set
        local opts = { buffer = ev.buf, silent = true, noremap = true }

        keymap("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "Go to Declaration" }))
        keymap("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Go to Definition" }))
        keymap("n", "K", function() vim.lsp.buf.hover({ border = border }) end, vim.tbl_extend("force", opts, { desc = "Hover Documentation" }))
        keymap("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "Go to Implementation" }))
        keymap("n", "<leader>sh", function() vim.lsp.buf.signature_help({ border = border }) end, vim.tbl_extend("force", opts, { desc = "Signature Help" }))
        keymap("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, vim.tbl_extend("force", opts, { desc = "Add Workspace Folder" }))
        keymap("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, vim.tbl_extend("force", opts, { desc = "Remove Workspace Folder" }))
        keymap("n", "<leader>wl", function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, vim.tbl_extend("force", opts, { desc = "List Workspace Folders" }))
        keymap("n", "<leader>D", vim.lsp.buf.type_definition, vim.tbl_extend("force", opts, { desc = "Type Definition" }))
        keymap("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename Symbol" }))
        keymap("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code Action" }))
        keymap("n", "gr", function()
            vim.lsp.buf.references(nil, { includeDeclaration = false })
        end, vim.tbl_extend("force", opts, { desc = "Find References" }))

        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        end
    end,
})

return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        {
            "folke/lazydev.nvim",
            ft = "lua",
            opts = {
                library = {
                    { path = "luvit-meta/library", words = { "vim%.uv" } },
                },
            },
        },
        { "Bilal2453/luvit-meta", lazy = true }, -- optional `vim.uv` typings
    },
    config = function()
        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        -- Python: Ruff (formatting/linting)
        vim.lsp.config.ruff = {
            capabilities = capabilities,
            on_attach = function(client, _)
                client.server_capabilities.documentFormattingProvider = true
                client.server_capabilities.documentRangeFormattingProvider = true
            end,
            init_options = {
                settings = {
                    lineLength = 120,
                    organizeImports = true,
                    fixAll = true,
                },
            },
        }
        vim.lsp.enable("ruff")

        -- Python: basedpyright (navigation + auto-import completions, type checking off to avoid numpy/library noise)
        vim.lsp.config.basedpyright = {
            capabilities = capabilities,
            settings = {
                basedpyright = {
                    analysis = {
                        autoSearchPaths = true,
                        autoImportCompletions = true,
                        useLibraryCodeForTypes = false,
                        diagnosticMode = "openFilesOnly",
                        typeCheckingMode = "off",
                    },
                },
            },
        }
        vim.lsp.enable("basedpyright")

        -- TypeScript
        vim.lsp.config.ts_ls = {
            capabilities = capabilities,
            init_options = {
                preferences = {
                    disableSuggestions = false,
                    quotePreference = "double",
                    importModuleSpecifierEnding = "minimal",
                },
            },
        }
        vim.lsp.enable("ts_ls")

        -- Svelte
        vim.lsp.config.svelte = {
            capabilities = capabilities,
            settings = {
                svelte = {
                    plugin = {
                        svelte = {
                            defaultScriptLanguage = "typescript",
                        },
                    },
                },
            },
        }
        vim.lsp.enable("svelte")

        -- Tailwind CSS
        vim.lsp.config.tailwindcss = {
            capabilities = capabilities,
            filetypes = {
                "html", "css", "scss", "javascript", "javascriptreact",
                "typescript", "typescriptreact", "svelte", "vue",
            },
            init_options = {
                userLanguages = { svelte = "html" },
            },
            settings = {
                tailwindCSS = {
                    experimental = {
                        classRegex = {
                            { "clsx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                            { "cn\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                        },
                    },
                    validate = true,
                },
            },
        }
        vim.lsp.enable("tailwindcss")

        -- CSS
        vim.lsp.config.cssls = { capabilities = capabilities }
        vim.lsp.enable("cssls")

        -- HTML
        vim.lsp.config.html = { capabilities = capabilities }
        vim.lsp.enable("html")

        -- Java: lightweight jdtls (only when java is installed; install via :MasonInstall jdtls)
        if vim.fn.executable("java") == 1 then
            vim.lsp.config.jdtls = { capabilities = capabilities }
            vim.lsp.enable("jdtls")
        end
    end,
}
