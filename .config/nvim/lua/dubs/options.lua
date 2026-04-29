-- set tabs to 4 spaces
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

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

-- for lspsaga lightbulbs
-- they flicker around, this helps them stay still
vim.opt.signcolumn = "yes"
