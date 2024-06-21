local telescope = require('telescope')

telescope.setup({
    pickers = {
        builtin = {
            theme = "dropdown",
        },
    },
})

telescope.load_extension('dap')

local builtin = require('telescope.builtin')
local keymap = vim.keymap
local opts = {silent = true, noremap = true}

keymap.set('n', 'ff', builtin.find_files, opts)
keymap.set('n', '<C-f>', builtin.live_grep, opts)
keymap.set('n', '<C-S-p>', builtin.builtin, opts)
keymap.set('n', '<C-b>', builtin.lsp_implementations, opts)
keymap.set('n', '<C-S-b>', builtin.lsp_references, opts)
