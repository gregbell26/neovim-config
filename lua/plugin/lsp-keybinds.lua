local keymap = vim.keymap
local lsp = vim.lsp.buf

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),

    callback = function(e)
        local opts = { buffer = e.buf, silent = false }

        -- insert mode - alt + enter -> view sig help
        keymap.set('i', "<M-cr>", lsp.signature_help, opts)

        keymap.set('n', "<leader>k", lsp.hover, opts)

        -- Add rename keybind - s + f6
        keymap.set({ 'i', 'n' }, "<F18>", lsp.rename, opts)

        -- add formatting with C+S+l
        keymap.set({ 'i', 'n', 'v' }, "<C-S-l>", lsp.format, opts)

        -- perfrom code action
        keymap.set({ 'n', 'v' }, "<M-cr>", function() vim.lsp.buf.code_action() end, opts)

        vim.api.nvim_create_autocmd("CursorHold", {
            buffer = e.buf,
            callback = function()
                local opts2 = {
                    focusable = false,
                    close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
                    border = 'rounded',
                    source = 'always',
                    prefix = ' ',
                    scope = 'cursor',
                }
                vim.diagnostic.open_float(nil, opts2)
            end,
        })
    end,

})
