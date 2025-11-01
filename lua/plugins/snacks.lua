return {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    opts = {
        bigfile = { enabled = true },
        dashboard = {
            preset = {
                keys = {
                    { icon = " ", key = "ff", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
                    { icon = " ", key = "fg", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
                    { icon = " ", key = "fr", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
                    { icon = " ", key = "<leader>q", desc = "Quit", action = ":qa" },
                },

                header = [[
 ██████╗ ██████╗ ██╗      ██████╗ ██████╗  █████╗ ██████╗  ██████╗     ███████╗ ██████╗██╗  ██╗ ██████╗  ██████╗ ██╗          ██████╗ ███████╗    ███╗   ███╗██╗███╗   ██╗███████╗███████╗
██╔════╝██╔═══██╗██║     ██╔═══██╗██╔══██╗██╔══██╗██╔══██╗██╔═══██╗    ██╔════╝██╔════╝██║  ██║██╔═══██╗██╔═══██╗██║         ██╔═══██╗██╔════╝    ████╗ ████║██║████╗  ██║██╔════╝██╔════╝
██║     ██║   ██║██║     ██║   ██║██████╔╝███████║██║  ██║██║   ██║    ███████╗██║     ███████║██║   ██║██║   ██║██║         ██║   ██║█████╗      ██╔████╔██║██║██╔██╗ ██║█████╗  ███████╗
██║     ██║   ██║██║     ██║   ██║██╔══██╗██╔══██║██║  ██║██║   ██║    ╚════██║██║     ██╔══██║██║   ██║██║   ██║██║         ██║   ██║██╔══╝      ██║╚██╔╝██║██║██║╚██╗██║██╔══╝  ╚════██║
╚██████╗╚██████╔╝███████╗╚██████╔╝██║  ██║██║  ██║██████╔╝╚██████╔╝    ███████║╚██████╗██║  ██║╚██████╔╝╚██████╔╝███████╗    ╚██████╔╝██║         ██║ ╚═╝ ██║██║██║ ╚████║███████╗███████║
 ╚═════╝ ╚═════╝ ╚══════╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝  ╚═════╝     ╚══════╝ ╚═════╝╚═╝  ╚═╝ ╚═════╝  ╚═════╝ ╚══════╝     ╚═════╝ ╚═╝         ╚═╝     ╚═╝╚═╝╚═╝  ╚═══╝╚══════╝╚══════╝
    what made you think i was sane?
]],
            },
            sections = {
                { section = "header" },
                { section = "keys",  gap = 1, padding = 1 },
            },
        },
        explorer = {
            replace_netrw = true,
        },
        indent = { enabled = true },
        input = {
            enabled = true,
        },
        picker = {
            win = {
                -- input window
                list = {
                    keys = {
                        ["/"] = "toggle_focus",
                        ["<CR>"] = "confirm",
                        ["<Down>"] = "list_down",
                        ["<Esc>"] = "cancel",
                        ["<S-CR>"] = { { "pick_win", "jump" } },
                        ["<S-Tab>"] = { "select_and_prev", mode = { "n", "x" } },
                        ["<Tab>"] = { "select_and_next", mode = { "n", "x" } },
                        ["<Up>"] = "list_up",
                        ["<a-d>"] = "inspect",
                        ["<leader>f"] = "toggle_follow",
                        ["<leader>h"] = "toggle_hidden",
                        ["<leader>i"] = "toggle_ignored",
                        ["<leader>m"] = "toggle_maximize",
                        ["<c-a>"] = "select_all",
                        ["<c-b>"] = "preview_scroll_up",
                        ["<c-d>"] = "list_scroll_down",
                        ["<c-f>"] = "preview_scroll_down",
                        ["<c-j>"] = "list_down",
                        ["<c-k>"] = "list_up",
                        ["<c-q>"] = "qflist",
                        ["<s-S>"] = "edit_split",
                        ["<c-t>"] = "tab",
                        ["<c-u>"] = "list_scroll_up",
                        ["s"] = "edit_vsplit",
                        ["<c-w>H"] = "layout_left",
                        ["<c-w>J"] = "layout_bottom",
                        ["<c-w>K"] = "layout_top",
                        ["<c-w>L"] = "layout_right",
                        ["?"] = "toggle_help_list",
                        ["G"] = "list_bottom",
                        ["gg"] = "list_top",
                        ["i"] = "focus_input",
                        ["j"] = "list_down",
                        ["k"] = "list_up",
                        ["q"] = "close",
                    },
                    b = {
                        minipairs_disable = true,
                    },
                },
            },
        },
        notifier = {
            timeout = 3000, -- default timeout in ms
            width = { min = 40, max = 0.4 },
            height = { min = 1, max = 0.6 },
            margin = { top = 0, right = 1, bottom = 0 },
            padding = true,
            sort = { "level", "added" },
            level = vim.log.levels.INFO,
            icons = {
                error = " ",
                warn = " ",
                info = " ",
                debug = " ",
                trace = " ",
            },
            keep = function(_)
                return vim.fn.getcmdpos() > 0
            end,
            style = "rounded",
            top_down = true,
            date_format = "%R",
            more_format = " ↓ %d lines ",
            refresh = 50,
        },
        quickfile = { enabled = true },
        scope = { enabled = true },
        scroll = { enabled = true },
        statuscolumn = { enabled = true },
        words = { enabled = true },
        gh = {

        }
    },
    keys = {
        { "ff",        function() Snacks.picker.files() end,       desc = "Find Files" },
        { "fg",        function() Snacks.picker.grep() end,        desc = "Find Text" },
        { "<leader>1", function() Snacks.explorer.open() end,      desc = "Explorer" },
        { "<leader>6", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
        { "<leader>t", function() Snacks.terminal.toggle() end,    desc = "Terminal" },

    },
}
