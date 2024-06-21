local mason = require('mason')
local mason_lsp_config = require('mason-lspconfig')

mason.setup()

mason_lsp_config.setup({
    ensure_installed = { "lua_ls", "pyright", "clangd", "texlab", "ltex", },
    automatic_installation = true,
})


local lspconfig = require('lspconfig')

local lsp_defaults = lspconfig.util.default_config

lsp_defaults.capabilities = vim.tbl_deep_extend(
    'force',
    lsp_defaults.capabilities,
    require('cmp_nvim_lsp').default_capabilities()
)

vim.diagnostic.config({
    -- needs iTerm2 Testing to work correctly
    underline = true,
    -- I have disabled this as it really gets in the way imo
    virtual_text = false,

})

-- ----------------
-- Snippets
-- ----------------

require('luasnip.loaders.from_vscode').lazy_load()

-- ----------------
-- Autocomplete
-- ----------------
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }

local cmp = require('cmp')
local luasnip = require('luasnip')

local select_opts = { behavior = cmp.SelectBehavior.Select }

cmp.setup({
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end
    },

    sources = {
        { name = 'nvim_lsp_signature_help' },
        { name = 'cmp_nvim_r' },
        { name = 'path' },
        { name = 'nvim_lsp',               keyword_length = 1 },
        { name = 'buffer',                 keyword_length = 3 },
        { name = 'luasnip',                keyword_length = 2 },
    },

    window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
    },

    formatting = {
        fields = { 'menu', 'abbr', 'kind' },
        format = function(entry, item)
            -- we can get the source from entry.source.name
            return item
        end,
        expandable_indicator = false,
    },

    mapping = {
        ['<up>'] = cmp.mapping.select_prev_item(select_opts),
        ['<down>'] = cmp.mapping.select_next_item(select_opts),

        ['<cr>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                local entry = cmp.get_selected_entry()

                if not entry then
                    cmp.select_next_item(select_opts)
                else
                    cmp.confirm()
                end
            else
                fallback()
            end
        end, { "i", "s" }),

        ['<tab>'] = cmp.mapping(function(fallback)
            local col = vim.fn.col('.') - 1

            if cmp.visible() then
                cmp.select_next_item(select_opts)
            elseif col == 0 or vim.fn.getline('.'):sub(col, col):match('%s') then
                fallback()
            else
                cmp.complete()
            end
        end, { "i", "s" }),

        ['<esp>'] = cmp.mapping.abort(),

        ['<C-u>'] = cmp.mapping.scroll_docs(-4),
        ['<C-d>'] = cmp.mapping.scroll_docs(4),
    },

    enabled = function()
        local context = require('cmp.config.context')

        -- disable cmp inside of telescope
        if vim.bo.buftype == 'prompt' then
            return false
        end

        if vim.api.nvim_get_mode().mode == 'c' then
            return true
        end

        return not context.in_treesitter_capture("comment")
            and not context.in_syntax_group("Comment")
    end


})



-- ----------------
-- LSP Servers
-- ----------------

-- NeoVim API plugin for Lua LSP
local neodev = require('neodev')
neodev.setup({
    library = {
        enabled = true,
        plugin = { 'nvim-dap-ui', "neotest", "telescope.nvim", "lspconfig" },
        types = true,
        pathStrict = true,
    }
})

-- Automatically setup all servers!

mason_lsp_config.setup_handlers{
    -- generic
    function (server_name)
        -- set up with default opts
        lspconfig[server_name].setup({})
    end,

    -- Python
    ["pyright"] = function ()
        local py_lsp = require("py_lsp")
        local util = require("lspconfig/util")

        py_lsp.setup({
            default_venv_name = ".venv",
        })

        lspconfig.pyright.setup({
            python = {
                autoSearchPaths = true,
                diagnosticMode = "workspace",
                useLibraryCodeForTypes = true

            },
            root_name = function(fname)
                return util.root_pattern(".git", "setup.py", "setup.cfg", "pyproject.toml", "requirements.txt")(fname) or
                    util.path(fname)
            end
        })
    end,

    -- Lua
    ["lua_ls"] = function()
        lspconfig.lua_ls.setup({
            settings = {
                Lua = {
                    completion = {
                        callSnippet = "Replace"
                    }
                }
            }

        })
    end,

    -- LaTeX and tex-like
    ["texlab"] = function ()
        lspconfig.texlab.setup({
            filetypes = { "tex", "bib", },
            texlab = {
                build = {
                    args = {
                        "-X",
                        "compile",
                        "%f",
                        "--synctex",
                        "--keep-logs",
                        "--keep-intermediates",
                    },
                    executable = "tectonic",
                    onSave = true,
                },
            }
        })
    end,

    -- spellcheck
    ["ltex"] = function()
        local ltex_file_types = {
            "bib",
            "latex",
            "gitcommit",
            "markdown",
            "plaintex",
            "rst",
            "rnoweb",
            "tex",
            "pandoc",
            "html",
        }

        lspconfig.ltex.setup({
            filetypes = ltex_file_types,
            settings = {
                ltex = {
                    langauge = "en-US",
                }
            }
        })

    end,
}
