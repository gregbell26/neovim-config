local treesitter = require("nvim-treesitter.configs")


treesitter.setup({
    ensure_installed = { "c", "python", "lua", "dap_repl" },
    auto_install = true,

    highlight = {
        enable = true,
    }

})
