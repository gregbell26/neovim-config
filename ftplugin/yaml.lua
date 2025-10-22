local config = {
      filetypes = { 'yaml.github' },
}

vim.lsp.config("gh_actions_ls", config)

vim.lsp.enable("gh_actions_ls")
