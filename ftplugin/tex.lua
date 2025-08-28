vim.treesitter.start(nil, "latex")

require("lsp.harper_ls")
vim.lsp.enable("harper_ls")


vim.lsp.config("texlab", {
    settings = {
        texlab = {
            build = {
                executable = "tectonic",
                args = {"-X", "compile", "-Z", "shell-escape", "%f"}
            },
        }
    }
})
vim.lsp.enable("texlab")

