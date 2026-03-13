-- Mason-lspconfig: Bridge between Mason and nvim-lspconfig
-- https://github.com/mason-org/mason-lspconfig.nvim

return {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
        "mason-org/mason.nvim",
        "neovim/nvim-lspconfig",
    },
    opts = {
        ensure_installed = {
            "ruff",
            "pyright",
            "jdtls",
            "ts_ls",
            "svelte",
            "tailwindcss",
            "cssls",
            "html",
        },
        automatic_enable = false,
    },
}
