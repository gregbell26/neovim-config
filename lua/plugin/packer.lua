-- bootstrap packer

local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
    -- vim.cmd [[packadd packer.nvim]]
    vim.o.runtimepath = vim.fn.stdpath('data') .. '/site/pack/*/start/*,' .. vim.o.runtimepath
    return true
  end
  return false
end


local packer_bootstrap = ensure_packer()

return require('packer').startup(function(use)
    use 'wbthomason/packer.nvim'

    use 'karb94/neoscroll.nvim'

    -- Color Theme 
    use 'folke/tokyonight.nvim'
    use 'projekt0n/github-nvim-theme'


    -- LSP stuff
    -- LSP config
    use 'neovim/nvim-lspconfig'
    use 'HallerPatrick/py_lsp.nvim'

    -- LSP auto complete stuff
    use 'hrsh7th/cmp-nvim-lsp'
    use 'hrsh7th/cmp-nvim-lsp-signature-help'
    use 'hrsh7th/cmp-buffer'
    use 'hrsh7th/cmp-path'
    use 'hrsh7th/cmp-cmdline'
    use 'hrsh7th/nvim-cmp'

    -- LuaSnip for snipets
    use 'L3MON4D3/LuaSnip'
    use 'saadparwaiz1/cmp_luasnip'

    -- Friendly Snippets bc why not
    use 'rafamadriz/friendly-snippets'

    -- Add mason for managing LSP servers
    use 'williamboman/mason.nvim'
    use 'williamboman/mason-lspconfig.nvim'

    -- Add dianogistics that dont make me want to hang myself
    use {'folke/trouble.nvim', requires= {'nvim-tree/nvim-web-devicons'}}

    -- Add vim completions for lua server
    use 'folke/neodev.nvim'

    use 'BurntSushi/ripgrep'

    use {'nvim-treesitter/nvim-treesitter', run = function()
            local ts_update = require('nvim-treesitter.install').update({ with_sync = true })
            ts_update()
        end,
    }

    use 'APZelos/blamer.nvim'

    -- Telescope for search
    use { 'nvim-telescope/telescope.nvim', tag = '0.1.2',  requires = { {'nvim-lua/plenary.nvim'} } }
    use { 'nvim-telescope/telescope-dap.nvim', requires = {'nvim-telescope/telescope.nvim'} }

    use {
        "nvim-telescope/telescope-file-browser.nvim",
        requires = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" }
    }

    -- Debug Adapter
    use 'mfussenegger/nvim-dap'
    use { "rcarriga/nvim-dap-ui", requires = {"mfussenegger/nvim-dap", "nvim-neotest/nvim-nio"} }
    use {'theHamsta/nvim-dap-virtual-text', requires={"mfussenegger/nvim-dap"} }
    use {'LiadOz/nvim-dap-repl-highlights', requires={"mfussenegger/nvim-dap"} }

    -- add support for different debug adapters
    use 'mfussenegger/nvim-dap-python'
    use "alfaix/neotest-gtest"
    use "Issafalcon/neotest-dotnet"

    -- Testing support
    use {
        "nvim-neotest/neotest",
        requires = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
            "antoinemadec/FixCursorHold.nvim"
        }
    }

    -- Add support for different test runners
    use {
        "nvim-neotest/neotest-python",
        requires = {
            "nvim-neotest/neotest",
        },
    }

    -- TabConfig
    use { 'alvarosevilla95/luatab.nvim', requires='kyazdani42/nvim-web-devicons' }

    -- Status config
    use { 'nvim-lualine/lualine.nvim', requires = { 'nvim-tree/nvim-web-devicons', opt = true } }

    -- Git Buffer Stuff
    use 'lewis6991/gitsigns.nvim'

    -- set config
    if packer_bootstrap then
        require('packer').sync()
    end
end)
