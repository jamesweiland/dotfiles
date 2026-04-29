return {
    {
        "ThePrimeagen/harpoon",
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = function()
            local harpoon = require("harpoon")
            local ui = require("harpoon.ui")
            local mark = require("harpoon.mark")
            return {
                -- open harpoon quick menu
                {"<leader>h", function() ui.toggle_quick_menu() end, desc = "Harpoon open quick menu"},
                -- add current file i'm on
                {"<leader>a", function() mark.add_file() end, desc = "Harpoon add file"},
                -- hotkeys for switching to file
                {"<leader>1", function() ui.nav_file(1) end, desc = "Harpoon select file 1"},
                {"<leader>2", function() ui.nav_file(2) end, desc = "Harpoon select file 2"},
                {"<leader>3", function() ui.nav_file(3) end, desc = "Harpoon select file 3"},
                {"<leader>4", function() ui.nav_file(4) end, desc = "Harpoon select file 4"},
            }
        end
    },
}

