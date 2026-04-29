return {
	"mrjones2014/smart-splits.nvim",
	lazy = false,
	config = {
		move_cursor_same_row = true,
	},
	keys = function()
		local mod = require("smart-splits")
		return {
			{
				"<C-j>",
				function()
					mod.move_cursor_left()
				end,
				desc = "move cursor left",
			},
			{
				"<C-k>",
				function()
					mod.move_cursor_down()
				end,
				desc = "move cursor down",
			},
			{
				"<C-l>",
				function()
					mod.move_cursor_up()
				end,
				desc = "move cursor up",
			},
			{
				"<C-;>",
				function()
					mod.move_cursor_right()
				end,
				desc = "move cursor right",
			},
			{
				"<M-j>",
				function()
					mod.resize_left()
				end,
				desc = "resize left",
			},
			{
				"<M-k>",
				function()
					mod.resize_down()
				end,
				desc = "resize down",
			},
			{
				"<M-l>",
				function()
					mod.resize_up()
				end,
				desc = "resize up",
			},
			{
				"<M-;>",
				function()
					mod.resize_right()
				end,
				desc = "resize right",
			},
		}
	end,
}
