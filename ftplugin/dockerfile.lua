require("nvim-treesitter").install({"dockerfile"})
vim.lsp.enable("dockerls")
vim.treesitter.start()

