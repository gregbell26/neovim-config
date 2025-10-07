local dap        = require("dap")
local netcoredbg = vim.fn.expand("$MASON/packages/netcoredbg/netcoredbg")

if vim.uv.os_uname().sysname == "Darwin" then
    require('netcoredbg-macOS-arm64').setup(require('dap'))
else
    dap.adapters.coreclr = {
        type = "executable",
        command = netcoredbg,
        args = { "--interpreter=vscode" }
    }
end


vim.lsp.config("roslyn", {
    settings = {
        ["csharp|inlay_hints"] = {
            csharp_enable_inlay_hints_for_implicit_object_creation = true,
            csharp_enable_inlay_hints_for_implicit_variable_types = true,
        },
        ["csharp|code_lens"] = {
            dotnet_enable_references_code_lens = true,
        },
    },
})
vim.lsp.enable("roslyn")
vim.treesitter.start()
