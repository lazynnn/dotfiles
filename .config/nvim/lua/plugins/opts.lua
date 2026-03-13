-- Plugin specifications for lazy.nvim
-- All plugins are imported from individual files in lua/plugins/

return {
    { import = "plugins.mason" },
    { import = "plugins.mason-lspconfig" },
    { import = "plugins.lsp" },
    { import = "plugins.java" },
    { import = "plugins.treesitter" },
    { import = "plugins.cmp" },
    { import = "plugins.ui" },
    { import = "plugins.editor" },
    { import = "plugins.formatter" },
}
