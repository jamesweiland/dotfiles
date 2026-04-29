return {
	"bekaboo/dropbar.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	keys = function()
		local dropbar = require("dropbar.api")
		return {
			{ "<leader>;", dropbar.pick, { desc = "Pick symbols in winbar" }, mode = { "n" } },
			{ "];", dropbar.goto_context_start, { desc = "Go to start of context" }, mode = { "n" } },
			{ "<leader>;", dropbar.select_next_context, { desc = "Select next context" }, mode = { "n" } },
		}
	end,
}
