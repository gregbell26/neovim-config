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
        require('neotest-gtest').setup({}),
        require('neotest-dotnet')({
            dap = {
                justMyCode = false,
            },
        }),
    }

})

keymap.set('n', '<leader><S-r>', function () require('neotest').run.run() end, nil)
keymap.set('n', '<leader><S-d>', function () require('neotest').run.run({strategy = 'dap'}) end, nil)
