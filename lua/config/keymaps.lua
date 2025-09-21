-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local map = vim.keymap.set

-- ,w    save buffer
map({ "i", "v", "n", "s" }, "<leader>w", "<CMD>w<CR>", { desc = "Save buffer" })

-- Q     quit via single keypress (Q)
map({ "n" }, "Q", "<CMD>qa<CR>", { desc = "Quit" })

-- Terminal mode navigation (works in both terminal insert and normal mode)
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { desc = "Navigate left from terminal" })
map("t", "<C-j>", "<C-\\><C-n><C-w>j", { desc = "Navigate down from terminal" })
map("t", "<C-k>", "<C-\\><C-n><C-w>k", { desc = "Navigate up from terminal" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { desc = "Navigate right from terminal" })
