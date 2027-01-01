-- Diagnostic keymaps (global)
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic", silent = true })

vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic", silent = true })
