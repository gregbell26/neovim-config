return {
    "romgrk/barbar.nvim",
    lazy = false,
    dependencies = {
        'lewis6991/gitsigns.nvim',
        'nvim-tree/nvim-web-devicons',
    },
    config = true,
    keys = {
        { "<leader>p", "<cmd>BufferPick<cr>" },
    },
}
