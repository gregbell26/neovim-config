local treesitter = require("nvim-treesitter.configs")


treesitter.setup({
    ensure_installed = { "c", "python", "lua", "cpp"},
    sync_install = false,
    auto_install = true,
    modules = {},
    ignore_install = {},

    highlight = {
        enable = true,
    },
})
