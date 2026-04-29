-- vim.lsp.log.set_level("debug")

local function setup(server, opts)
	vim.lsp.config(server, opts)
	vim.lsp.enable(server)
end

--- helper to format on save
--- @param client vim.lsp.Client
--- @param bufnr integer
---@diagnostic disable-next-line: unused-local
local function request_format_and_edit(client, bufnr)
	local fmt_result =
		client:request_sync("textDocument/formatting", vim.lsp.util.make_formatting_params(), 3000, bufnr)
	local edits = fmt_result and fmt_result.result
	if edits then
		vim.lsp.util.apply_text_edits(edits, bufnr, client.offset_encoding)
	end
	-- vim.lsp.buf.format({
	-- 	async = false,
	-- 	filter = function(client_)
	-- 		return client.name == client_.name
	-- 	end,
	-- })
end

--- Registers a BufWritePre autocmd that formats via the given client.
--- @param client vim.lsp.Client
--- @param bufnr integer
---@diagnostic disable-next-line: unused-function, unused-local
local function on_save_format(client, bufnr)
	vim.api.nvim_create_autocmd("BufWritePre", {
		buffer = bufnr,
		callback = function()
			request_format_and_edit(client, bufnr)
		end,
	})
end

--- Registers a BufWritePre autocmd that runs fixAll then format via the given client.
---@param client vim.lsp.Client
---@param bufnr integer
---@param fix_kind string e.g. "source.fixAll.biome" or "source.fixAll.ruff"
local function on_save_fix_and_format(client, bufnr, fix_kind)
	vim.api.nvim_create_autocmd("BufWritePre", {
		buffer = bufnr,
		callback = function()
			-- 1. fixAll
			local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
			params.context = { only = { fix_kind }, diagnostics = {} }
			local response = client:request_sync("textDocument/codeAction", params, 3000, bufnr)
			local actions = response and response.result or {}

			-- print("response: " .. vim.inspect(response))
			-- print("actions: " .. vim.inspect(actions))
			for _, action in ipairs(actions) do
				-- print("kind: " .. action.kind)
				if action.kind == fix_kind then
					local resolved = client:request_sync("codeAction/resolve", action, 3000, bufnr)
					local edit = resolved and resolved.result and resolved.result.edit
					if edit then
						vim.lsp.util.apply_workspace_edit(edit, client.offset_encoding)
					end
				end
			end
			-- 2. format
			request_format_and_edit(client, bufnr)
		end,
	})
end

-- Lua
setup("lua_ls", {
	cmd = { "lua-language-server" },
	settings = {
		Lua = {
			workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
			diagnostics = { globals = { "vim" } },
			codeLens = { enable = false },
			telemetry = { enable = false },
		},
	},
	on_attach = function(client, _)
		-- client.server_capabilities.documentFormattingProvider = false
		-- client.server_capabilities.documentRangeFormattingProvider = false
	end,
})

setup("stylua", {
	on_attach = function(client, bufnr)
		vim.api.nvim_create_autocmd("BufWritePre", {
			buffer = bufnr,
			callback = function()
				vim.lsp.buf.format({
					async = false,
					filter = function(client_)
						return client.name == client_.name
					end,
				})
			end,
		})
	end,
})

-- TypeScript/JavaScript
setup("ts_ls", {
	workspace_required = true,
	-- on_attach = function(client, _)
	-- 	client.server_capabilities.documentFormattingProvider = false
	-- 	client.server_capabilities.documentRangeFormattingProvider = false
	-- end,
})

-- TypeScript/JavaScript linter + formatter
setup("biome", {
	on_attach = function(client, bufnr)
		on_save_fix_and_format(client, bufnr, "source.fixAll.biome")
	end,
})

-- Python type checker
setup("ty", {
	settings = {
		ty = { diagnosticMode = "workspace" },
	},
})

-- Python linter + formatter
setup("ruff", {
	on_attach = function(client, bufnr)
		client.server_capabilities.hoverProvider = false
		on_save_fix_and_format(client, bufnr, "source.fixAll.ruff")
	end,
})
