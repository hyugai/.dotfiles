local servers = {
	[1] = "mason-org/mason-lspconfig.nvim", --LSPs
	dependencies = {
		"neovim/nvim-lspconfig",
		{
			[1] = "mason-org/mason.nvim", --Linters & Formatters
			opts = {
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			},
		},
	},
	opts = {
		automatic_enable = {
			exclude = { "ruff" }, -- Conform uses the Ruff CLI for Python formatting.
		},
		ensure_installed = {
			"awk_ls",
			"lua_ls",
			"clangd",
			"bashls",
			"pyright",
			"texlab",
			"vtsls",
			"lemminx",
			"roslyn_ls",
		},
	},
}

local tools = {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	dependencies = { "mason-org/mason.nvim" },
	opts = {
		ensure_installed = {
			"stylua",
			"clang-format",
			"shfmt",
			"shellcheck",
			"ruff",
			"latexindent",
			"bibtex-tidy",
			"tree-sitter-cli",
		},
	},
}

return { servers, tools }
