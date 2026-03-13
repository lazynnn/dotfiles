-- Global keymappings
-- Leader key is set to <Space>

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- General
keymap("n", "<leader>ww", "<C-w>w", vim.tbl_extend("force", opts, { desc = "Switch Window" }))
keymap("n", "<leader>wh", "<C-w>h", vim.tbl_extend("force", opts, { desc = "Window Left" }))
keymap("n", "<leader>wj", "<C-w>j", vim.tbl_extend("force", opts, { desc = "Window Down" }))
keymap("n", "<leader>wk", "<C-w>k", vim.tbl_extend("force", opts, { desc = "Window Up" }))
keymap("n", "<leader>wl", "<C-w>l", vim.tbl_extend("force", opts, { desc = "Window Right" }))
keymap("n", "<leader>wq", "<C-w>q", vim.tbl_extend("force", opts, { desc = "Close Window" }))
keymap("n", "<leader>ws", "<C-w>s", vim.tbl_extend("force", opts, { desc = "Split Horizontal" }))
keymap("n", "<leader>wv", "<C-w>v", vim.tbl_extend("force", opts, { desc = "Split Vertical" }))

-- Buffer navigation
keymap("n", "<leader>bn", ":bnext<CR>", vim.tbl_extend("force", opts, { desc = "Next Buffer" }))
keymap("n", "<leader>bp", ":bprevious<CR>", vim.tbl_extend("force", opts, { desc = "Previous Buffer" }))
keymap("n", "<leader>bd", ":bdelete<CR>", vim.tbl_extend("force", opts, { desc = "Delete Buffer" }))
keymap("n", "<leader>bl", ":buffers<CR>", vim.tbl_extend("force", opts, { desc = "List Buffers" }))

-- Terminal (toggleterm)
keymap({ "n", "v", "i" }, "<C-t>", "<cmd>ToggleTerm<CR>", { desc = "Toggle Terminal" })
keymap("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>", vim.tbl_extend("force", opts, { desc = "Terminal Horizontal" }))
keymap("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<CR>", vim.tbl_extend("force", opts, { desc = "Terminal Vertical" }))
keymap("n", "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", vim.tbl_extend("force", opts, { desc = "Terminal Float" }))

-- Bufferline
keymap({ "n", "v", "i" }, "<C-p>", "<cmd>BufferLinePick<CR>", { desc = "Pick Buffer" })
keymap({ "n", "v", "i" }, "<C-o>", "<cmd>BufferLinePickClose<CR>", { desc = "Pick & Close Buffer" })
keymap("n", "<leader>bc", "<cmd>BufferLinePickClose<CR>", vim.tbl_extend("force", opts, { desc = "Close Buffer" }))
keymap("n", "<leader>bP", "<cmd>BufferLineTogglePin<CR>", vim.tbl_extend("force", opts, { desc = "Pin/Unpin Buffer" }))
keymap("n", "<leader>bD", "<cmd>BufferLineSortByDirectory<CR>", vim.tbl_extend("force", opts, { desc = "Sort by Directory" }))
keymap("n", "<leader>bL", "<cmd>BufferLineSortByExtension<CR>", vim.tbl_extend("force", opts, { desc = "Sort by Extension" }))

-- Formatting
keymap({ "n", "v", "i" }, "<C-M-l>", function()
    vim.lsp.buf.format({ async = true })
end, { desc = "Format Buffer" })
keymap("n", "<leader>fm", function()
    vim.lsp.buf.format({ async = true })
end, vim.tbl_extend("force", opts, { desc = "Format Buffer" }))

-- Search and replace
keymap("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], vim.tbl_extend("force", opts, { desc = "Search & Replace Word" }))
keymap("v", "<leader>sr", [["hy:%s/<C-r>h//gI<Left><Left><Left>]], vim.tbl_extend("force", opts, { desc = "Search & Replace Selection" }))

-- Quick fixes
keymap("n", "<leader>qn", ":cnext<CR>", vim.tbl_extend("force", opts, { desc = "Next Quickfix" }))
keymap("n", "<leader>qp", ":cprevious<CR>", vim.tbl_extend("force", opts, { desc = "Previous Quickfix" }))
keymap("n", "<leader>ql", ":clist<CR>", vim.tbl_extend("force", opts, { desc = "List Quickfix" }))
keymap("n", "<leader>qo", ":copen<CR>", vim.tbl_extend("force", opts, { desc = "Open Quickfix" }))
keymap("n", "<leader>qc", ":cclose<CR>", vim.tbl_extend("force", opts, { desc = "Close Quickfix" }))

-- Clear search highlight
keymap("n", "<Esc>", ":noh<CR>", opts)

-- Move lines
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move Line Down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move Line Up" })

-- Keep cursor in place when joining lines
keymap("n", "J", "mzJ`z", opts)

-- Better paste
keymap("v", "p", '"_dP', opts)

-- Yank to system clipboard
keymap({ "n", "v" }, "<leader>y", '"+y', vim.tbl_extend("force", opts, { desc = "Yank to Clipboard" }))
keymap("n", "<leader>Y", '"+Y', vim.tbl_extend("force", opts, { desc = "Yank Line to Clipboard" }))

-- Delete to void register
keymap({ "n", "v" }, "<leader>d", '"_d', vim.tbl_extend("force", opts, { desc = "Delete to Void" }))

-- Center on search navigation
keymap("n", "n", "nzzzv", opts)
keymap("n", "N", "Nzzzv", opts)
