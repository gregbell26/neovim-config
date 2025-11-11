local keymap = vim.keymap

-- close all on ,Q
keymap.set("n", "<leader>q", "<cmd>wqall<cr>")
keymap.set("n", "q", "<cmd>close<cr>")

-- close current tab / buffer on ,c
keymap.set("n", "<leader>c", "<cmd>BufferClose<cr>")
keymap.set("n", "<leader>C", "<cmd>BufferCloseAllButCurrentOrPinned<cr>")
keymap.set("n", "<leader>w", "<cmd>w<cr>")
keymap.set("n", "<leader>v", "<cmd>vsplit<cr>")
keymap.set("n", "<leader>s", "<cmd>split<cr>")
