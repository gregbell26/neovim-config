local telescope = require('telescope')

telescope.setup({
    pickers = {
        builtin = {
            theme = "dropdown",
        },
    },
})

local builtin = require('telescope.builtin')
local keymap = vim.keymap

keymap.set('n', 'ff', builtin.find_files, {})
keymap.set('n', '<C-S-f>', builtin.live_grep, {})
keymap.set('n', '<C-S-p>', builtin.builtin, {})
keymap.set('n', '<C-b>', builtin.lsp_implementations, {})
keymap.set('n', '<C-S-b>', builtin.lsp_references, {})
