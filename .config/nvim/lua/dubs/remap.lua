vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- motion keys (left, down, up, right)
vim.keymap.set({ "n", "v" }, "j", "h", { noremap = true })
vim.keymap.set({ "n", "v" }, "k", "j", { noremap = true })
vim.keymap.set({ "n", "v" }, "l", "k", { noremap = true })
vim.keymap.set({ "n", "v" }, ";", "l", { noremap = true })

-- repeat previous f, t, F, or T movement
vim.keymap.set({ "n", "x" }, "'", ";")

-- refresh netrw buffer
-- default mapping for this is <C-l> which doesn't work with smart-splits, so we have to override ourselves
vim.keymap.set("n", "<Leader>r", "<Plug>NetrwRefresh", { noremap = true })

-- add new line in normal mode without entering insert mode
vim.keymap.set("n", "<CR>", "o<Esc>k", { noremap = true })
vim.keymap.set("n", "<S-CR>", "O<Esc>l", { noremap = true })
-- set <CR> to be regular in quickfix
vim.api.nvim_create_autocmd("FileType", {
	pattern = "qf",
	callback = function()
		vim.keymap.set("n", "<CR>", "<CR>", { buffer = true, noremap = true })
	end,
})

-- paste without overwriting
vim.keymap.set("v", "p", "P")

-- clear search highlighting
vim.keymap.set("n", "<Esc>", ":nohlsearch<cr>")

-- A selects all
vim.keymap.set("n", "A", "gg^vG$")

-- ctrl+tab jumps to next buffer, shift+ctrl+tab jumps to prev buffer
vim.keymap.set("n", "<C-Tab>", ":bn")
vim.keymap.set("n", "<S-C-Tab>", ":bp")

-- open config
vim.keymap.set("n", "<leader>C", ":e ~/.config/nvim/<cr>")

-- save
vim.keymap.set("n", "<leader>s", ":w<cr>")
