-- need to register dockercompose.yaml (and its variations) as yaml.docker-compose

vim.filetype.add({
    pattern = {
        [".*compose.yaml"] = "yaml.docker-compose",
        [".*compose.yml"] = "yaml.docker-compose",
        ["*.compose.yaml"] = "yaml.docker-compose",
        ["*.compose.yml"] = "yaml.docker-compose",
    },
})
