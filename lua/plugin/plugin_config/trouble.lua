local keymap = vim.keymap
local trouble = require("trouble")

trouble.setup()


keymap.set('n', "<leader>6", function () require("trouble").toggle() end)


