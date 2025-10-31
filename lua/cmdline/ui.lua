vim.o.cmdheight = 0

local attached = false
local cmd_buf, cmd_win

local function ensure_cmdline()
    if not (cmd_buf and vim.api.nvim_buf_is_valid(cmd_buf)) then
        cmd_buf = vim.api.nvim_create_buf(false, true)
    end

    if not (cmd_win and vim.api.nvim_win_is_valid(cmd_win)) then
        local w = math.floor(vim.o.columns * 0.5)
        local opts = {
            relative = "editor",
            width = w,
            height = 1,
            row = math.floor(vim.o.lines * 0.8),
            col = math.floor((vim.o.columns - w) / 2),
            style = "minimal",
            border = "rounded",
            noautocmd = true,
        }
        cmd_win = vim.api.nvim_open_win(cmd_buf, false, opts)
    end
end

local function handle_event(event, ...)
    if event == "cmdline_show" then
        local content, pos, firstc = ...
        ensure_cmdline()
        local text = firstc .. table.concat(vim.tbl_map(function(c) return c[2] end, content), "")
        vim.api.nvim_buf_set_lines(cmd_buf, 0, -1, false, { text })
        vim.api.nvim_win_set_cursor(cmd_win, { 1, pos + 1 })
    elseif event == "cmdline_pos" then
        local pos = ...
        if cmd_win and vim.api.nvim_win_is_valid(cmd_win) then
            vim.api.nvim_win_set_cursor(cmd_win, { 1, pos + 1 })
        end
    elseif event == "cmdline_hide" then
        if cmd_win and vim.api.nvim_win_is_valid(cmd_win) then
            vim.api.nvim_win_close(cmd_win, true)
        end
        cmd_buf, cmd_win = nil, nil
    end
end

-- if not attached then
    vim.ui_attach(80, 24, { ext_cmdline = true })
    vim.on_ui_event(function(event, ...)
        handle_event(event, ...)
    end)
--     attached = true
-- end
