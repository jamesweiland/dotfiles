return {
	{
		-- completion engine
		"hrsh7th/nvim-cmp",
		dependencies = {
			"nvim-autopairs",
			"hrsh7th/cmp-nvim-lsp", -- nvim-cmp source for lsp
			"hrsh7th/cmp-buffer", -- nvim-cmp source for buffer words
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
		},
		config = function()
			local cmp_autopairs = require("nvim-autopairs.completion.cmp")
			local cmp = require("cmp")
			local luasnip = require("luasnip")

			-- integrate autopairs
			cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				mapping = cmp.mapping.preset.insert({
					["<C-Space>"] = cmp.mapping.complete(),
					["<CR>"] = cmp.mapping.confirm({ select = false }),
					["<Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						else
							fallback()
						end
					end, { "i", "s" }),
					["<S-Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						elseif luasnip.jumpable(-1) then
							luasnip.jump(-1)
						else
							fallback()
						end
					end, { "i", "s" }),
					["<C-e>"] = cmp.mapping.abort(),
					["C-j"] = cmp.mapping(function(fallback)
						if luasnip.expand_or_locally_jumpable() then
							luasnip.expand_or_jump()
						else
							fallback()
						end
					end),
					["C-k"] = cmp.mapping(function(fallback)
						if luasnip.jumpable(-1) then
							luasnip.expand_or_jump(-1)
						else
							fallback()
						end
					end),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "buffer" },
				}),
			})
		end,
	},
	{
		-- lspsaga: pretty ui for lsp stuff
		"jamesweiland/lspsaga.nvim", -- track my branch that fixes deprecation warnings while it's not merged with main
		branch = "fix/deprecated-diagnostics",
		keys = {
			{
				"gd",
				function()
					vim.cmd("Lspsaga goto_definition")
				end,
				desc = "Go to definition",
				mode = { "n" },
			},
			{
				"gp",
				function()
					vim.cmd("Lspsaga peek_definition")
				end,
				desc = "Peek definition",
				mode = { "n" },
			},
			{
				"gr",
				function()
					vim.cmd("Lspsaga finder")
				end,
				desc = "Lspsaga finder",
				mode = { "n" },
			},
			{
				"K",
				function()
					vim.cmd("Lspsaga hover_doc")
				end,
				desc = "Hover",
				mode = { "n" },
			},
			{
				"<leader>K",
				function()
					vim.cmd("Lspsaga hover_doc ++keep")
				end,
				desc = "Hover persistent",
				mode = { "n" },
			},
			{
				"<leader>rn",
				function()
					vim.cmd("Lspsaga rename")
				end,
				desc = "Rename symbol",
				mode = { "n" },
			},
			{
				"<leader>ca",
				function()
					vim.cmd("Lspsaga code_action")
				end,
				desc = "Code Action",
				mode = { "n" },
			},
			{
				"]d",
				function()
					vim.cmd("Lspsaga diagnostic_jump_next")
				end,
				desc = "Next diagnostic",
				mode = { "n" },
			},
			{
				"[d",
				function()
					vim.cmd("Lspsaga diagnostic_jump_prev")
				end,
				desc = "Previous diagnostic",
				mode = { "n" },
			},
			{
				"<leader>e",
				function()
					vim.cmd("Lspsaga show_line_diagnostics")
				end,
				desc = "Line diagnostics",
				mode = { "n" },
			},
			{
				"<leader>ci",
				function()
					vim.cmd("Lspsaga incoming_calls")
				end,
				desc = "Incoming Call Hierarchy",
				mode = { "n" },
			},
			{
				"<leader>co",
				function()
					vim.cmd("Lspsaga outgoing_calls")
				end,
				desc = "Outgoing Call Hierarchy",
				mode = { "n" },
			},
		},
		opts = {
			breadcrumbs = { enable = false },
			lightbulb = { enable = false },
			diagnostic = {
				show_code_action = true,
			},
		},
	},
	{
		"neovim/nvim-lspconfig", -- lsp config: language server default configs
	},
	{
		"mason-org/mason.nvim",
		dependencies = { "mason-org/mason-lspconfig.nvim" },
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"ts_ls",
					"ty",
					"clangd",
				},
			})
		end,
	},
}
