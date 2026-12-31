-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
-- local map = vim.keymap.set

local map = vim.keymap.set

-- Ctrl+Shift+K: cancella la riga
map({ "n", "i" }, "<C-S-k>", "<cmd>delete _<cr>")
map("x", "<C-S-k>", ":delete _<cr>")
-- Ctrl+D: duplica
map({ "n", "i" }, "<C-d>", "<cmd>t.<cr>")
map("x", "<C-d>", ":t'><cr>")

-- Ctrl+C: copia
map("n", "<C-c>", '"+yy')
map("x", "<C-c>", '"+y')
map("i", "<C-c>", "<cmd>yank +<cr>")

-- Ctrl+X: taglia
map("n", "<C-x>", '"+dd')
map("x", "<C-x>", '"+d')
map("i", "<C-x>", "<cmd>delete +<cr>")

-- Ctrl+V: incolla
map("n", "<C-v>", '"+p')
map("x", "<C-v>", '"+P')
map("i", "<C-v>", "<C-r><C-o>+")
map("c", "<C-v>", "<C-r>+")

-- Ctrl+A: seleziona tutto
map("n", "<C-a>", "ggVG")
map("i", "<C-a>", "<Esc>ggVG")

-- Ctrl+P: cerca file, Ctrl+B: elenco file
map({ "n", "i" }, "<C-p>", "<cmd>lua Snacks.picker.files()<cr>")
map({ "n", "i" }, "<C-b>", "<cmd>lua Snacks.explorer()<cr>")

-- Ctrl+F: cerca nel file
map("n", "<C-f>", "/")
vim.keymap.set("i", "<C-f>", "<Esc>/")

-- Ctrl+Shift+F: cerca nei file del progetto
map({ "n", "i" }, "<C-S-f>", function()
  Snacks.picker.grep()
end)

-- Ctrl+Z: annulla
map("n", "<C-z>", "u")
map("i", "<C-z>", "<cmd>undo<cr>")

-- Ctrl+Shift+Z: ripristina
map("n", "<C-S-z>", "<C-r>")
map("i", "<C-S-z>", "<cmd>redo<cr>")
