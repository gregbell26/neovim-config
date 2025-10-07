return {
    "Cliffback/netcoredbg-macOS-arm64.nvim",
    enabled = function ()
        return vim.uv.os_uname().sysname == "Darwin"
    end,
    dependencies = { "mfussenegger/nvim-dap" }
}
