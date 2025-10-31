return {
    {
        "projekt0n/github-nvim-theme",
        lazy = false,
        priority = 1000,
        opts = {},
        config = function()
            require('github-theme').setup({})
        end
    },
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "night",
        },
    },
    {
        "navarasu/onedark.nvim",
        lazy = true,
        priority = 1000,
        opts = {
            style = "deep",
        }
    },
    {
        "rebelot/kanagawa.nvim",
        lazy = true,
        priority = 1000,
        opts = true,

    }

}
