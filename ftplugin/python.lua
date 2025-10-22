vim.lsp.config("pyright", {
    settings = {
        python = {
            analysis = {
                diagnosticMode = "workspace",
                typeCheckingMode = "standard",
                autoImportCompletions = true,
                useLibraryCodeForTypes = true,
            },
        },
    },
})

vim.lsp.enable("pyright")
vim.treesitter.start()
