require("nvim-treesitter").install({"go"})
vim.lsp.enable("gopls")
vim.treesitter.start()
