-- Only keymaps LazyVim does NOT already provide.
-- Everything that used to live here as a LazyVim duplicate has a built-in
-- equivalent, documented in README.md ("Where did my keymaps go?").
-- LazyVim defaults: ~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/config/keymaps.lua

-- Space alone does nothing (it is still the leader key for sequences)
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

-- Delete single character without yanking
vim.keymap.set("n", "x", '"_x', { silent = true })

-- Keep last yanked text when pasting over a selection
vim.keymap.set("v", "p", '"_dP', { silent = true })

-- Scroll and keep cursor centered (not mapped by LazyVim)
vim.keymap.set("n", "<C-d>", "<C-d>zz", { silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { silent = true })

-- Save / quit (LazyVim saves with <C-s> and quits with <leader>qq)
vim.keymap.set("n", "<D-s>", "<cmd>w<CR>", { silent = true })
vim.keymap.set("n", "<C-q>", "<cmd>q<CR>", { silent = true })

-- Resize window with arrow keys (LazyVim only maps <C-Up>/<C-Down>/<C-Left>/<C-Right>)
vim.keymap.set("n", "<Up>", "<cmd>resize +2<CR>", { silent = true, desc = "Increase Window Height" })
vim.keymap.set("n", "<Down>", "<cmd>resize -2<CR>", { silent = true, desc = "Decrease Window Height" })
vim.keymap.set("n", "<Left>", "<cmd>vertical resize -2<CR>", { silent = true, desc = "Decrease Window Width" })
vim.keymap.set("n", "<Right>", "<cmd>vertical resize +2<CR>", { silent = true, desc = "Increase Window Width" })

-- Replace word under cursor
vim.keymap.set("n", "<leader>j", "*``cgn", { silent = true })

-- Leave insert mode without reaching for <Esc>
vim.keymap.set("i", "jk", "<Esc>", { silent = true })
vim.keymap.set("i", "kj", "<Esc>", { silent = true })
