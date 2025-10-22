return {
    {
        "theHamsta/nvim-dap-virtual-text",
        opts = {
            enabled = true,
            enabled_commands = true,
            highlight_changed_variables = true,
            highlight_new_as_changed = false,
            show_stop_reason = true,
            commented = false,
            only_first_definition = true,
            all_references = false,
            clear_on_continue = false,
            virt_text_pos = 'eol',

            all_frames = false,
            virt_lines = false,
            virt_text_win_col = nil
        },
    },
    {
        "mfussenegger/nvim-dap",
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
}
