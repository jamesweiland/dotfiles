local function get_appearance()
	local handle = io.popen("gsettings get org.gnome.desktop.interface color-scheme")
	if handle then
		local result = handle:read("*a")
		handle:close()
		if result:find("dark") then
			return "dark"
		end
	end
	return "light"
end

return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
		config = function()
			if get_appearance() == "dark" then
				vim.cmd("colorscheme tokyonight-storm")
			else
				vim.cmd("colorscheme tokyonight-day")
			end
		end,
	},
}
