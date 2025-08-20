require("nvim-treesitter").install({"python"})
vim.lsp.config("pyright", {
    settings = {
        python = {
            analysis = {
                diagnosticMode = "workspace",
                typeCheckingMode = "strict",
                autoImportCompletions = true,
                useLibraryCodeForTypes = true,
            },
        },
    },
})
vim.lsp.enable("pyright")
vim.treesitter.start()
