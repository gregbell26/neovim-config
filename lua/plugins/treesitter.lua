return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main",
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({ "lua", "dockerfile", "go", "helm", "java", "python", "terraform", "latex",
            "bibtex", "typescript", "tsx", "jsx", "markdown", "markdown_inline", "sql", "c_sharp", "javascript", "html",
            "cpp" })
    end
}
