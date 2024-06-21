local keymap = vim.keymap

-- <cr> == carriage return
-- <leader> == ,

-- ,w to write
keymap.set('n', '<leader>w', "<cmd>w<cr>", { silent = true })

-- ,w! to sudo write

-- this has issues atm - it seems that nvim doesnt actually have the the utils package
keymap.set('n', "<leader>w!", function() require('utils').sudo_write() end, { silent = true })

keymap.set('', '<leader><cr>', "<cmd>noh<cr>", { silent = true})

-- Tab keybinds
keymap.set('', '<leader>tn', "<cmd>tabnew<cr>", { silent = true})
keymap.set('', '<leader>tc', "<cmd>tabclose<cr>", { silent = true})
keymap.set('', '<leader>t<leader>', "<cmd>tabnext<cr>", {silent = true})
keymap.set('', '<leader>c', "<cmd>close<cr>", {silent = true})
keymap.set('', '<leader>q', "<cmd>qall<cr>", {silent = true})


keymap.set('n', '0', '^')

