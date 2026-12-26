-- General options
vim.o.autoindent = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.mouse = "n" --see :help 'mouse'
vim.o.termguicolors = true --see :help 'termguicolors'
vim.o.laststatus = 0 --see :help 'laststatus'

local function set_cursor_line_highlight()
	vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#ff9e64", bold = true })
end

set_cursor_line_highlight()
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("CursorLineHighlight", { clear = true }),
	callback = set_cursor_line_highlight,
})

-- File search
vim.opt.path = {
	".", -- current dir
	"**", -- recursive
}
vim.opt.wildignore = {
	-- git
	"*/.git/*",

	-- node / frontend
	"*/node_modules/*",

	-- python
	"*/__pycache__/*",
	"*.pyc",
	"*/venv/*",
	"*/.venv/*",

	-- build
	"*/build/*",
	"*/dist/*",
	"*.o",
	"*.obj",
	"*.so",
	"*.a",

	-- latex
	"*.aux",
	"*.log",
	"*.out",
	"*.toc",
	"*.fdb_latexmk",
	"*.fls",
	"*.synctex.gz",
	"*.bbl",
	"*.blg",

	-- binary / heavy
	"*.pdf",
	"*.jpg",
	"*.png",
	"*.zip",
}
