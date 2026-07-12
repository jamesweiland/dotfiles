vim.g.mapleader = " "

-- relative line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- set tabs to 4 spaces
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- disable linewrap
vim.opt.wrap = false

-- disable highlight search and enable incremental search
vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

-- never have less than 8 lines above/below when scrolling
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
-- vim.opt.sidescroll = 1

-- for lspsaga lightbulbs
-- they flicker around, this helps them stay still
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50
-- vim.opt.colorcolumn = "80"

-- save an undofile so i can use undotree
vim.opt.undofile = true

-- search is case-insensitive
vim.opt.ignorecase = true

-- copy to system clipboard
vim.opt.clipboard = "unnamedplus"

-- disable 'ignorecase' option if at least one letter contains uppercase characters
vim.opt.smartcase = true

-- setup autocompletion popup
vim.o.completeopt = "menu,menuone,noinsert"

-- treesitter code folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldenable = false
