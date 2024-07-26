local keymap = vim.keymap
local neotest = require("neotest")

local get_python_path = function ()
    if vim.loop.os_uname().sysname == "Windows_NT" then
        return ".venv/Scripts/python.exe"
    end

    return ".venv/bin/python"
end

neotest.setup({
    adapters = {
        require("neotest-python")({
            dap = {
                justMyCode = false,
            },

            python = get_python_path(),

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
