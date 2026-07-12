-- checks if current buffer or netrw directory is inside a git repo
local function in_git_repo()
	-- 1) If this is a normal file buffer, use vim.fs.root on it
	-- print("in git repo fired")
	local name = vim.api.nvim_buf_get_name(0)

	if vim.fn.isdirectory(name) then
		local dir = vim.b.netrw_curdir or vim.fn.getcwd()
		-- print("dir: " .. dir)

		local git_root = vim.fs.find(".git", {
			path = dir,
			upward = true,
			type = "directory",
			stop = vim.loop.os_homedir(),
		})[1]

		-- print("git root: " .. git_root)
		return git_root ~= nil
	end

	if name ~= "" then
		return vim.fs.root(0, ".git") ~= nil
	end

	return false
end

return {
	-- make version control better
	{
		"tpope/vim-fugitive",
		event = { "VimEnter", "BufReadPre", "BufNewFile", "User NetrwBrowse" },
		cond = in_git_repo,
	},
	-- see modified lines in a file
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		cond = in_git_repo,
		opts = {
			on_attach = function(bufnr)
				local gs = require("gitsigns")
				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
				end
				map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
				map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
				map("v", "<leader>hs", function()
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Stage hunk (visual)")
				map("v", "<leader>hr", function()
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				end, "Remove hunk (visual)")
			end,
		},
	},
	-- git diffs
	{
		"sindrets/diffview.nvim",
	},
}
