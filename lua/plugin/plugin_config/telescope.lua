require('telescope').setup({})

local builtins = require('telescope.builtin')
local keymap = vim.keymap

keymap.set('n', 'ff', builtins.find_files, {})
-- keymap.set('n', 'fg', builtins.find_grep, {})
keymap.set('n', '<C-b>', builtins.lsp_implementations, {})
keymap.set('n', '<C-S-b>', builtins.lsp_references, {})
