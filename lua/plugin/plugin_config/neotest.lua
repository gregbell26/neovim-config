local keymap = vim.keymap
local neotest = require("neotest")


neotest.setup({
    adapters = {
        require("neotest-python")({
            dap = {
                justMyCode = false,
            },

            python = ".venv/bin/python",

            is_test_file = function (file_path)
                return string.match(file_path, "test_?[%a%d_]*%.py$") ~= nil
            end,
        }),
    }

})

keymap.set('n', '<F22>', function () require('neotest').run.run() end, nil)

