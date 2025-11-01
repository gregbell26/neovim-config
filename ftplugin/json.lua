vim.treesitter.start(0, "json")

local config = {
    settings = {
        schema = require("schemastore").json.schemas(),
        validate = { enable = true },
    }
}

vim.lsp.config("jsonls", config)
vim.lsp.enable("jsonls")
