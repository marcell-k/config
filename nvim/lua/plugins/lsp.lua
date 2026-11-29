local servers = { "pyrefly", "ruff", "gopls", "taplo", "lua_ls", "zls" }
return {
	{ "mason-org/mason.nvim", opts = {} },
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		opts = {
			ensure_installed = servers,
			automatic_enable = false,
		},
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			vim.diagnostic.config({ virtual_text = false, signs = false, underline = true })

			-- ruff
			vim.lsp.config("ruff", {
				on_attach = function(c)
					c.server_capabilities.hoverProvider = false
				end,
			})

			-- taplo
			vim.lsp.config("taplo", {
				settings = {
					evenBetterToml = {
						fmt = {
							columnWidth = 100,
							arrayAutoCollapse = true,
							arrayAutoExpand = true,
							arrayTrailingComma = false,
						},
					},
				},
			})
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = { globals = { "vim", "rex" } },
						workspace = {
							checkThirdParty = false,
							library = { vim.env.VIMRUNTIME },
						},
						telemetry = { enable = false },
					},
				},
			})
			vim.lsp.enable(servers)
		end,
	},
}
