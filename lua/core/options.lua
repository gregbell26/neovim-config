local opt = vim.opt
local api = vim.api

-- ----------------
-- General settings
-- ----------------

opt.history = 500

-- If file is changed outside of vim, prompt to reload
opt.autoread = true
api.nvim_create_autocmd({'FocusGained', 'BufEnter'}, {
	pattern = '*',
	callback = function()
		api.nvim_command('checktime')
	end
})

-- Map <leader> to ','
-- For some goofy reason these ones arent in the opt table
vim.g.mapleader = ','
vim.g.maplocalleader = ','

opt.encoding = 'utf-8'
opt.ffs = 'unix,dos,mac'

-- We die like men (backup off)
opt.backup = false
opt.wb = false
opt.swapfile = false

-- Disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- ----------------
-- Wild Menu config
-- ----------------

opt.wildmenu = true
opt.wildignore = '*.o,*~,*.pyc,*./__pycache__/*,*./.git/*,*/.DS_Store'

-- ----------------
-- General UI Config
-- ----------------

opt.ruler = true
opt.cmdheight = 1
-- Turn on line numbers
opt.number = true

-- Show matching brace when hovering
opt.showmatch = true

-- Disable error bells
opt.errorbells = false

-- Real gamers dont use the mouse
opt.mouse = ''

-- Allow tabs to show when we only have one tab
-- 0 never 
-- 1 more than 1
-- 2 always
opt.showtabline = 2

-- ----------------
-- Search Config
-- ----------------

opt.ignorecase = true

-- Highlight matches as typing
opt.incsearch = true

-- Highlight search
opt.hlsearch = true

-- ----------------
-- Text editing
-- ----------------

opt.expandtab = true
opt.smarttab = true

-- 4 spaces so help me god
opt.shiftwidth = 4
opt.tabstop = 4

-- auto indent
opt.ai = true

-- smart indent
-- Disableing due issues with python / JS
-- treesitter also has support for this
-- opt.si = true

-- Wrap lines
opt.wrap = true

-- force signcolumn to always be open
-- see `:h signcolumn`
opt.signcolumn = "yes";


local platform_config = function ()
    if vim.loop.os_uname().sysname == "Windows_NT" then
        vim.o.shell = "pwsh"
        vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;"
        vim.o.shellredir = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
        vim.o.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
        vim.o.shellquote = ""
        vim.o.shellxquote = ""
    end
end

platform_config()















