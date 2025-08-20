require("nvim-treesitter").install({"lua"})
vim.lsp.enable("lua_ls")
vim.treesitter.start()
