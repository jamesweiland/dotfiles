local os = require("os")
-- pull in the wezterm api
local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- use client-side decorations with buttons and resizable border
config.window_decorations = "RESIZE"

-- keep wayland on
config.enable_wayland = false

-- sync color scheme with system (light vs dark)
if wezterm.gui.get_appearance():find("Dark") then
	config.color_scheme = "tokyonight_storm"
else
	config.color_scheme = "tokyonight_day"
	-- the tab bar stays as wezterms default, which is dark
	config.use_fancy_tab_bar = false
	config.colors = {
		tab_bar = {
			background = "#f0ede8", -- match dayfox background
			active_tab = {
				bg_color = "#f0ede8",
				fg_color = "#1d1d2e",
			},
			inactive_tab = {
				bg_color = "#ddd8d0",
				fg_color = "#6a6a8a",
			},
			new_tab = {
				bg_color = "#ddd8d0",
				fg_color = "#6a6a8a",
			},
		},
	}
end

-- config.color_scheme = 'Tokyo Night Storm (Gogh)'
-- config.color_scheme = 'tokyonight_night'
config.font = wezterm.font("FiraCode Nerd Font")

-- remove padding between panes
config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

-- keymappings
-- set leader to ctrl+a
config.leader = {
	key = "a",
	mods = "CTRL",
	timout_milliseconds = 2000,
}

-- smart splits stuff
local function is_vim(pane)
	-- this is set by the plugin, and unset on ExitPre in Neovim
	return pane:get_user_vars().IS_NVIM == "true"
end

local direction_keys = {
	j = "Left",
	k = "Down",
	l = "Up",
	[";"] = "Right",
}

local function split_nav(resize_or_move, key)
	return {
		key = key,
		mods = resize_or_move == "resize" and "META" or "CTRL",
		action = wezterm.action_callback(function(win, pane)
			if is_vim(pane) then
				-- pass the keys through to vim/nvim
				win:perform_action({
					SendKey = { key = key, mods = resize_or_move == "resize" and "META" or "CTRL" },
				}, pane)
			else
				if resize_or_move == "resize" then
					win:perform_action({ AdjustPaneSize = { direction_keys[key], 3 } }, pane)
				else
					win:perform_action({ ActivatePaneDirection = direction_keys[key] }, pane)
				end
			end
		end),
	}
end

-- callbacks for growing/shrinking the window itself
local WINDOW_RESIZE_STEP = 50
wezterm.on("grow-window-right", function(window, pane)
	local dims = window:get_dimensions()
	if not dims.is_full_screen then
		window:set_inner_size(dims.pixel_width + WINDOW_RESIZE_STEP, dims.pixel_height)
	end
end)
wezterm.on("shrink-window-left", function(window, pane)
	local dims = window:get_dimensions()
	if not dims.is_full_screen then
		window:set_inner_size(dims.pixel_width - WINDOW_RESIZE_STEP, dims.pixel_height)
	end
end)
wezterm.on("grow-window-down", function(window, pane)
	local dims = window:get_dimensions()
	if not dims.is_full_screen then
		window:set_inner_size(dims.pixel_width, dims.pixel_height + WINDOW_RESIZE_STEP)
	end
end)
wezterm.on("shrink-window-up", function(window, pane)
	local dims = window:get_dimensions()
	if not dims.is_full_screen then
		window:set_inner_size(dims.pixel_width, dims.pixel_height - WINDOW_RESIZE_STEP)
	end
end)

config.keys = {
	-- create a new pane (bottom, horizontal)
	{ key = "k", mods = "LEADER", action = wezterm.action.SplitPane({ direction = "Down" }) },
	{ key = ";", mods = "LEADER", action = wezterm.action.SplitPane({ direction = "Right" }) },
	{ key = "j", mods = "LEADER", action = wezterm.action.SplitPane({ direction = "Left" }) },
	{ key = "l", mods = "LEADER", action = wezterm.action.SplitPane({ direction = "Up" }) },
	-- make the pane take up the full window
	{ key = "f", mods = "ALT", action = wezterm.action.TogglePaneZoomState },
	-- ctrl + (j,k,l,;) to move between panes
	split_nav("move", "j"),
	split_nav("move", "k"),
	split_nav("move", "l"),
	split_nav("move", ";"),
	-- alt + (j,k,l,;) to resize panes
	split_nav("resize", "j"),
	split_nav("resize", "k"),
	split_nav("resize", "l"),
	split_nav("resize", ";"),
	{ key = "j", mods = "ALT|SHIFT", action = wezterm.action.EmitEvent("shrink-window-left") },
	{ key = "k", mods = "ALT|SHIFT", action = wezterm.action.EmitEvent("grow-window-down") },
	{ key = "l", mods = "ALT|SHIFT", action = wezterm.action.EmitEvent("shrink-window-up") },
	{ key = ":", mods = "ALT|SHIFT", action = wezterm.action.EmitEvent("grow-window-right") },
}

return config
