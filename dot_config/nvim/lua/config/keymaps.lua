local opts = { noremap = true, silent = true }
--local keymap = vim.api.nvim_set_keymap
local keymap = vim.keymap.set

--keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- clear search highlight on Esc
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- don't change paste register when pasting over somthing
keymap("v", "p", '"_dP', opts) 

-- stay in visual mode when indenting
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- move text up/down (normal mode)
keymap("n", "<A-k>", ":m -2<CR>", opts)
keymap("n", "<A-j>", ":m +1<CR>", opts)

-- move text up/down (visual mode)
keymap("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
keymap("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)










