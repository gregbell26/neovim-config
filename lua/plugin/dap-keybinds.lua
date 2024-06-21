local keymap = vim.keymap

local opts = {silent = true, noremap = true}

keymap.set('n', "<F9>", require("dap").continue, opts)
keymap.set('n', "<F21>", require("dap").continue, opts)
keymap.set('n', "<F32>", require("dap").toggle_breakpoint, opts)
keymap.set('n', "<F8>", require("dap").step_over, opts)
keymap.set('n', "<F7>", require("dap").step_into, opts)
keymap.set('n', "<F20>", require("dap").step_out, opts)
keymap.set('n', "<F26>", require("dap").terminate, opts)
keymap.set('n', "<F56>", require("dapui").eval, opts)

