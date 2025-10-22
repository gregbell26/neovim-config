vim.filetype.add({
    pattern = {
        ["Charts.yaml"] = "helm",
        ["values.*.yaml"] = "helm",
    },
})
