vim.treesitter.start(nil, "latex")

vim.lsp.config("texlab", {
    settings = {
        texlab = {
            build = {
                executable = "tectonic",
                args = { "-X", "compile", "-Z", "shell-escape", "%f" }
            },
        }
    }
})
vim.lsp.enable("texlab")

vim.o.spell = true

-- Use the vim.ui.select for spell suggest rather than the kinda shitty UI
vim.keymap.set('n', 'z=', function()
    local word = vim.fn.expand("<cword>")
    vim.ui.select(vim.fn.spellsuggest(word), {}, function(choice)
        local current_line = vim.api.nvim_get_current_line()
        local start_col = current_line:find(word, 1, true)
        local current_line_num, _ = unpack(vim.api.nvim_win_get_cursor(0))

        current_line_num = current_line_num - 1

        if not choice or not start_col then
            return
        end

        start_col = start_col - 1
        local end_col = start_col + #word
        vim.api.nvim_buf_set_text(0, current_line_num, start_col, current_line_num, end_col, { choice })
    end)
end, { buffer = 0, })
