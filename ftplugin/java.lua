local jdtls_install_path = vim.fn.expand("$MASON/packages/jdtls/")
local java_debug_install_path = vim.fn.expand("$MASON/packages/java-debug-adapter/")
local java_test_install_path = vim.fn.expand("$MASON/packages/java-debug-adapter/")

local config_file = "config_mac_arm"

if vim.uv.os_uname().sysname == "Darwin" then
    config_file = "config_mac_arm"
elseif vim.loop.os_uname().sysname == "Windows_NT" then
    config_file = "config_win"
elseif vim.loop.os_uname().sysname == "Linux" then
    config_file = "config_linux"
end


local bundles = {
    vim.fn.glob(vim.fs.joinpath(java_debug_install_path, "extension/server", "com.microsoft.java.debug.plugin-*.jar")),
}

vim.list_extend(bundles,
    vim.split(vim.fn.glob(vim.fs.joinpath(java_test_install_path, "extension/server", "*.jar"), 1), "\n"))

local config = {
    cmd = {
        'java',
        '-Declipse.application=org.eclipse.jdt.ls.core.id1',
        '-Dosgi.bundles.defaultStartLevel=4',
        '-Declipse.product=org.eclipse.jdt.ls.core.product',
        '-Dlog.protocol=true',
        '-Dlog.level=ALL',
        '-Xmx1g',
        '--add-modules=ALL-SYSTEM',
        '--add-opens', 'java.base/java.util=ALL-UNNAMED',
        '--add-opens', 'java.base/java.lang=ALL-UNNAMED',
        string.format('-javaagent:%s', vim.fs.joinpath(jdtls_install_path, "lombok.jar")),
        '-jar', vim.fn.glob(vim.fs.joinpath(jdtls_install_path, "plugins", "org.eclipse.equinox.launcher_*.jar")),
        '-configuration', vim.fs.joinpath(jdtls_install_path, config_file),
        '-data', vim.fn.expand("~/.cache/jdtls-workspaces/") .. vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t'),
    },
    root_dir = vim.fs.root(0, { ".git", "pom.xml" }),
    settings = {
        signatureHelp = { enable = true },
        sources = {
            organizeImports = {
                starThreshold = 9999,
                staticStarThreshold = 9999,
            },
        },
        java = {
            inlayHints = {
                parameterNames = {
                    enabled = "all",
                },
            },
        },
    },
    init_options = {
        bundles = bundles,
    },
}

require("jdtls").start_or_attach(config)
require('jdtls.dap').setup_dap_main_class_configs()
vim.treesitter.start()
