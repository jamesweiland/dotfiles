return {
    {
        "nvim-telescope/telescope.nvim",
        tag = "v0.2.0",
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = function()
            local builtin = require("telescope.builtin")

            return {
                { "<leader>ff", builtin.find_files,                                                       desc = "Telescope find files" },
                { "<leader>gf", builtin.git_files,                                                        desc = "Telescope git files" },
                { "<leader>pf", function() builtin.grep_string({ search = vim.fn.input("Grep > ") }) end, desc = "Telescope grep string" }
            }
        end,
    },
}
