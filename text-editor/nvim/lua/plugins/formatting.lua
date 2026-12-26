return {
	[1] = "stevearc/conform.nvim",

	dependencies = { "mason-org/mason.nvim" },

	event = { "BufReadPre", "BufNewFile" },

	opts = {
		formatters_by_ft = {
			awk = { "gawk" },

			lua = { "stylua" },

			c = { "clang_format" },

			cpp = { "clang_format" },

			sh = { "shfmt" },

			python = {
				"ruff_fix",
				"ruff_format",
				"ruff_organize_imports",
			},

			tex = { "latexindent" },
			plaintex = { "latexindent" },
			bib = { "bibtex-tidy" },
		},

		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	},

	keys = {
		{
			"<leader>fm",
			function()
				require("conform").format({ async = false, lsp_format = "fallback" })
			end,
			desc = "Trigger formatter for current file",
		},
	},
}
