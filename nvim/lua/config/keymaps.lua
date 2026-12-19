local opts = {
	noremap = true,
	silent = true,
}

-- Diagnostic keymaps (global)
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, vim.tbl_extend("force", opts, { desc = "Previous diagnostic" }))

vim.keymap.set("n", "]d", vim.diagnostic.goto_next, vim.tbl_extend("force", opts, { desc = "Next diagnostic" }))

-- Database keymaps
vim.keymap.set("n", "<leader>db", "<cmd>DBUIToggle<CR>", { desc = "Toggle Database UI" })

vim.keymap.set("n", "<leader>da", "<cmd>DBUIAddConnection<CR>", { desc = "Add Database Connection" })

vim.keymap.set("n", "<leader>df", "<cmd>DBUIFindBuffer<CR>", { desc = "Find Database Buffer" })
