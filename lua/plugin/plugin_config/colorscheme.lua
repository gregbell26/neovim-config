local tokyonight = require('tokyonight')

tokyonight.setup({
    style = "night",
    dim_inactive = true,
    on_colors = function(colors) end,
    on_highlights =function (highlights, colors) end,
})

local github = require('github-theme')

github.setup({})

vim.cmd.colorscheme("github_dark")
