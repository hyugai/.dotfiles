local colors = require("ui.colors")
local signs = require("ui.signs")

local severity = vim.diagnostic.severity

local function set_diagnostic_highlights()
	for name, color in pairs(colors.linter) do
		vim.api.nvim_set_hl(0, "Diagnostic" .. name, { fg = color })
	end
end

set_diagnostic_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("DiagnosticHighlights", { clear = true }),
	callback = set_diagnostic_highlights,
})

-- Diagnostics
vim.diagnostic.config({
	virtual_lines = {
		current_line = true,
		format = function(diagnostic)
			if diagnostic.source then
				return string.format("%s (%s)", diagnostic.message, diagnostic.source)
			end

			return diagnostic.message
		end,
	},

	underline = false,
	severity_sort = true,

	signs = {
		text = {
			[severity.ERROR] = signs.linter.Error,
			[severity.WARN] = signs.linter.Warn,
			[severity.INFO] = signs.linter.Info,
			[severity.HINT] = signs.linter.Hint,
		},
	},

	update_in_insert = false,
})

vim.opt.signcolumn = "yes:1"
