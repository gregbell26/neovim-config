vim.treesitter.start(nil, "yaml")

if vim.bo.filetype == "yaml.github" then
    local config = {
        filetypes = { 'yaml.github' },
    }

    vim.lsp.config("gh_actions_ls", config)

    vim.lsp.enable("gh_actions_ls")
elseif vim.bo.filetype == "yaml.docker-compose" then
    vim.lsp.enable("docker_compose_language_service")
elseif vim.bo.filetype == "yaml.heml" then
    vim.lsp.enable("helm_ls")
    vim.treesitter.start(nil, "helm")
end
