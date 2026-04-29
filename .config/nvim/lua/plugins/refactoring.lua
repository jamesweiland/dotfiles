return {
	"ThePrimeagen/refactoring.nvim",
	dependencies = {
		"lewis6991/async.nvim",
	},
	opts = {},
	lazy = false,
	keys = function()
		local refactoring = require("refactoring")
		return {
			{
				"<leader>re",
				function()
					return refactoring.refactor("Extract Function")
				end,
				mode = { "n", "x" },
				expr = true,
			},
		}
	end,
}
