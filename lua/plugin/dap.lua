local dap_vt = require("nvim-dap-virtual-text")
local dap = require("dap")
local dapui = require("dapui")


local get_python_path = function ()
    if vim.loop.os_uname().sysname == "Windows_NT" then
        return "/mason/packages/debugpy/venv/Scripts/python.exe"
    end

    return "/mason/packages/debugpy/venv/bin/python"
end

require('nvim-dap-repl-highlights').setup()


require("dap-python").setup(vim.fn.stdpath("data") .. get_python_path())

dap.adapters.codelldb = {
    type="server",
    port=1300,
    executable = {
        command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
        args={"--port", 1300},
    }
}

dap.adapters.netcoredbg = {
    type = 'executable',
    command = vim.fn.stdpath("data") .. '/packages/netcoredbg/netcoredbg',
    args = {'--interpreter=vscode'}
}

dap.configurations.cpp = {
  {
    name = "Launch file",
    type = "codelldb",
    request = "launch",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = '${workspaceFolder}',
    stopOnEntry = false,
  },
}

dap.configurations.c = dap.configurations.cpp
dap.configurations.rust = dap.configurations.cpp

dap_vt.setup({
    enabled = true,
    enabled_commands = false,
    highlight_changed_variables = true,
    highlight_new_as_changed = true,
    show_stop_reason = true,
    commented = false,
    only_first_definition = true,
    all_references = false,
    clear_on_continue = false,

    display_callback = function(variable, buf, stackframe, node, options)
        if options.virt_text_pos == 'inline' then
            return ' = ' .. variable.value
        else
            return variable.name .. ' = ' .. variable.value
        end
    end,

})

-- Dap UI setup
dapui.setup({
    controls = {
        element = "repl",
        enabled = true,
        icons = {
            disconnect = "",
            pause = "",
            play = "",
            run_last = "",
            step_back = "",
            step_into = "",
            step_out = "",
            step_over = "",
            terminate = ""
        }
    },
    element_mappings = {},
    expand_lines = true,
    floating = {
        border = "single",
        mappings = {
            close = { "q", "<Esc>" }
        }
    },
    force_buffers = true,
    icons = {
        collapsed = "",
        current_frame = "",
        expanded = ""
    },
    layouts = { {
        elements = {
            {
                id = "scopes",
                size = 0.
            },
            {
                id = "watches",
                size = 0.25
            }
        },
        position = "left",
        size = 40
    },
        {
            elements = {
                {
                    id = "console",
                    size = .5,
                },
                {
                    id = "repl",
                    size = .5,
                },
            },
            position = "bottom",
            size = 10
        }
    },
    mappings = {
        edit = "e",
        expand = { "<CR>", "<2-LeftMouse>" },
        open = "o",
        remove = "d",
        repl = "r",
        toggle = "t"
    },
    render = {
        indent = 1,
        max_value_lines = 100
    }
})




-- Set up listeners for dap-ui to automatically open when debugging is starting
dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end
dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end
