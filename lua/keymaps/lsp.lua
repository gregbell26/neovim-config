--- @param options vim.lsp.LocationOpts.OnList
local function open_list(options)
    vim.ui.select(options.items, {
        prompt = options.title,
    }, function(item, idx)
    end)
end


vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(_)
        vim.keymap.set("n", "ca", function() vim.lsp.buf.code_action() end)
        vim.keymap.set({ "n", "i" }, "<C-b>", function() vim.lsp.buf.definition() end)
        vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format() end)
        vim.keymap.set("n", "<leader><leader>", function() vim.lsp.buf.hover() end)
        vim.keymap.set("n", "<leader>r", function() vim.lsp.buf.rename() end)
        vim.keymap.set("n", "<leader>k", function() vim.lsp.buf.signature_help() end)
    end
})
