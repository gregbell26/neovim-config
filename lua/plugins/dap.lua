return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "theHamsta/nvim-dap-virtual-text", -- recommended
    },
    keys = {
        { "<F21>", function() require("dap").continue() end },
        { "<F9>",  function() require("dap").continue() end },
        { "<F2>",  function() require("dap").terminate() end },
        { ",b",    function() require("dap").toggle_breakpoint() end },
        { ",bc",   function() require("dap").toggle_breakpoint(vim.fn.input("condition"), nil, nil) end },
        { "<F8>",  function() require("dap").step_over() end },
        { "<F7>",  function() require("dap").step_into() end },
        { ",3",    function() require("dap").repl.toggle(nil, 'belowright split') end },
        { ",4", function()
            local widgets = require("dap.ui.widgets")
            local sidebar = widgets.sidebar(widgets.scopes)
            sidebar.toggle()
        end }
    },
}
