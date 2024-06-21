local chadtree_settings = {
    -- Keybinds 
    ["keymap.quit"] = {"q"},
    ["keymap.change_dir"] = {},

    ["keymap.change_focus"] = {"c"},
    ["keymap.change_focus_up"] = {"C"},
    ["keymap.primary"] = {"o", "<enter>"},
    ["keymap.tertiary"] = {"O", "t"},

    ["keymap.v_split"] = {"s"},
    ["keymap.h_split"] = {"S"},
    ["keymap.open_sys"] = {},

    ["keymap.link"] = {},
    ["keymap.trash"] = {},

    ["keymap.filter"] = {},

    ["keymap.toggle_follow"] = {},
    ["keymap.toggle_version_control"] = {},

    ["view.sort_by"] = {"is_folder", "ext", "file_name"}


}


vim.api.nvim_set_var("chadtree_settings", chadtree_settings)


vim.keymap.set('', "<leader>1", "<cmd>CHADopen<cr>", {silent = true})


