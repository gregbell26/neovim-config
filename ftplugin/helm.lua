require("nvim-treesitter").install({"helm"})
vim.lsp.enable("helm_ls")
vim.treesitter.start()
