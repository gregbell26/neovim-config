return {
    {
        "rcasia/neotest-java",
        dependencies = {
            "mfussenegger/nvim-jdtls",
        },
    },
    {
        "nvim-neotest/neotest-python",
    },
    {
        "nsidorenco/neotest-vstest",
    },
    {
        "nvim-neotest/neotest",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "mfussenegger/nvim-dap", -- for the debugger
            "nvim-treesitter/nvim-treesitter",
        },
        config = function()
            require("neotest").setup({
                adapters = {
                    require("neotest-python")({
                        dap = { justMyCode = false },
                        runner = "unittest",
                        is_test_file = function(path)
                            return string.find(string.lower(path), "test")
                        end,
                    }),
                    require("neotest-java")({
                        incremental_build = true,
                    }),
                    require("neotest-vstest")({
                        dap_settings = {
                            type = "coreclr",
                        }
                    }),
                }
            })
        end,
        keys = {
            { "<leader>tr",  function() require("neotest").run.run() end,                     "Run nearest test" },
            { "<leader>td",  function() require("neotest").run.run({ strategy = "dap" }) end, "Debug nearest test" },
            { "<leader>tf",  function() require("neotest").run.run(vim.fn.expand("%s")) end,  "Run test file" },
            { "<leader>2",   function() require("neotest").summary.toggle() end,              "Toggle summary window" },
            { "<leader>tvr", function() require("neotest").output.open({ enter = true }) end, "Toggle summary window" },
        },
    }
}
