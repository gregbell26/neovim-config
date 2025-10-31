vim.filetype.add({
    pattern = {
        ["Charts.yaml"] = "yaml.helm",
        ["values.*.yaml"] = "yaml.helm",
    },
})
