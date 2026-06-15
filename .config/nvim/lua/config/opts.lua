local options = {
    fileencoding = "utf-8",
    guifont = "mono:h16",
    hlsearch = true,
    ignorecase = true,
    smartcase = true,
    showmatch = true,

    tabstop = 4,
    softtabstop = 4,
    shiftwidth = 4,
    expandtab = true,
    number = true,
    cursorline = true,
    ruler = false,
    laststatus = 2,

    syntax = "ON",
    clipboard = "unnamedplus",
}

for k, v in pairs(options) do
    vim.opt[k] = v
end

-- Diagnostic Config & Keymaps
-- See :help vim.diagnostic.Opts
vim.diagnostic.config {
    update_in_insert = false,
    severity_sort = true,
    float = { border = 'rounded', source = 'if_many' },
    underline = { severity = vim.diagnostic.severity.ERROR },

    virtual_text = false,
    virtual_lines = true,

    jump = { on_jump = function() vim.diagnostic.open_float() end },
}
