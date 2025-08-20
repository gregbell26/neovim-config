local opt = vim.opt
local api = vim.api

-- ----------------
-- General settings
-- ----------------

opt.history = 500

-- If file is changed outside of vim, prompt to reload
opt.autoread = true
api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, {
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
opt.relativenumber = true
opt.cul = true
opt.culopt = "number"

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

-- global status line (one for everything)
vim.o.laststatus = 3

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

opt.fileformats = "unix"

-- disable unneeded providers
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0


local platform_config = function()
    if vim.loop.os_uname().sysname == "Windows_NT" then
        vim.o.shell = "pwsh"
        vim.o.shellcmdflag =
        "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;"
        vim.o.shellredir = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
        vim.o.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
        vim.o.shellquote = ""
        vim.o.shellxquote = ""

        local user_profile = vim.fn.getenv 'USERPROFILE'
        local pyenv_win_source = user_profile .. "/.pyenv/pyenv-win/"

        -- if io_utils.exists(pyenv_win_source .. "version") then
        --     local python_version, _ = string.gsub(io_utils.read(pyenv_win_source .. "version"), "%s", "")
        --
        --     vim.g.python3_host_prog = pyenv_win_source .. "versions/" .. python_version .. "/python.exe"
        -- else
        --     vim.notify("Failed to load default global Python version from '" .. user_profile .. pyenv_win_source .. "'.\nEnsure Python is installed and that a version is set as the global version.", vim.log.levels.ERROR)
        -- end
    end
end

platform_config()
