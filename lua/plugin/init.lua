-- IMPORTANT: Require is relative to base directory

-- import packer + all packages
require('plugin.packer')

-- require config files
require('plugin.plugin_config.neoscroll')
<<<<<<< HEAD
=======
require('plugin.plugin_config.chadtree')
>>>>>>> 92f211c962f25e4d1a01bc817d611c5c3d708e2a
require('plugin.plugin_config.colorscheme')
require('plugin.plugin_config.telescope')
require('plugin.plugin_config.luatab')
require('plugin.plugin_config.lualine')
require('plugin.plugin_config.gitsigns')
require('plugin.plugin_config.treesitter')
require('plugin.plugin_config.trouble')

-- add lsp stuffs
require('plugin.lsp')
require('plugin.lsp-keybinds')

-- add dap stuffs
require('plugin.dap')
require('plugin.dap-keybinds')

-- add testing stuffs
require('plugin.plugin_config.neotest')

