return {
    'saghen/blink.cmp',
    version = "1.*",
    opts = {
        keymap = { preset = "super-tab" },

        enabled = function() return not vim.tbl_contains({ "typr" }, vim.bo.filetype) end,

        completion = {
            documentation = {
                auto_show = true
            },
            list = {
                selection = {
                    preselect = false,
                    auto_insert = false,
                }
            },
            menu = {
                draw = {
                    treesitter = {"lsp"},
                },
            },
            ghost_text = {
                enabled = true,
            }
        },

        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
    },
}
