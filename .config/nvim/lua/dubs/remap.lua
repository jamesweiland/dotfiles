vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- motion keys (left, down, up, right)
vim.keymap.set({ "n", "v" }, "j", "h")
vim.keymap.set({ "n", "v" }, "k", "j")
vim.keymap.set({ "n", "v" }, "l", "k")
vim.keymap.set({ "n", "v" }, ";", "l")

-- repeat previous f, t, F, or T movement
vim.keymap.set({ "n", "x" }, "'", ";")

-- refresh netrw buffer
-- default mapping for this is <C-l> which doesn't work with smart-splits, so we have to override ourselves
vim.keymap.set("n", "<Leader>r", "<Plug>NetrwRefresh")

-- move lines in visual mode
vim.keymap.set("v", "K", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "L", ":m '<-2<CR>gv=gv")

-- join lines without moving cursor
vim.keymap.set("n", "J", "mzJ`z")

-- keep cursor in middle when jumping pages
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-f>", "<C-f>zz")
vim.keymap.set("n", "<C-b>", "<C-b>zz")

-- shortcut to replace all occurences
vim.keymap.set("n", "<leader>%", ":%s/\\<<C-R><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>")
vim.keymap.set("x", "<leader>%", [["hy:%s/\V<C-r>h/<C-r>h/gI<Left><Left><Left>]])
-- vim.keymap.set("x", "<leader>%", [[:%s/\%V<C-r>"//gI<Left><Left><Left>]])

-- vim.keymap.set("x", "<leader>%", [[:s/\V<C-r>"//gI<Left><Left><Left>]])

-- add new line in normal mode without entering insert mode
vim.keymap.set("n", "<CR>", "o<Esc>k")
vim.keymap.set("n", "<S-CR>", "O<Esc>l")
-- set <CR> to be regular in quickfix
vim.api.nvim_create_autocmd("FileType", {
	pattern = "qf",
	callback = function()
		vim.keymap.set("n", "<CR>", "<CR>", { buffer = true })
	end,
})

-- paste without overwriting
vim.keymap.set("v", "p", "P")

-- clear search highlighting
vim.keymap.set("n", "<Esc>", ":nohlsearch<cr>")

-- <leader>ya yanks all
vim.keymap.set("n", "<leader>ya", "gg^vG$y<c-o>")

-- ctrl+tab jumps to next buffer, shift+ctrl+tab jumps to prev buffer
vim.keymap.set("n", "<C-Tab>", ":bn")
vim.keymap.set("n", "<S-C-Tab>", ":bp")

-- open config
vim.keymap.set("n", "<leader>C", ":e ~/.config/nvim/<cr>")

-- save
vim.keymap.set("n", "<leader>s", ":w<cr>")
