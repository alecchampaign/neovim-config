-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
vim.keymap.set({"n", "v"}, "Y", [["+y]])  -- yank to system clipboard
vim.keymap.set({"n", "v"}, "P", [["+p]])  -- paste from system clipboard
vim.keymap.set("n", "YY", [["+yy]])       -- yank whole line to system clipboard
