return {
	[1] = "nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local treesitter = require("nvim-treesitter")
		local install_dir = vim.fn.stdpath("data") .. "/site"
		vim.fn.mkdir(install_dir, "p")
		treesitter.setup({ install_dir = install_dir })

		local parsers_by_filetype = {
			awk = "awk",
			sh = "bash",
			c = "c",
			cpp = "cpp",
			javascript = "javascript",
			javascriptreact = "javascript",
			python = "python",
			typescript = "typescript",
			typescriptreact = "tsx",
		}
		local group = vim.api.nvim_create_augroup("TreesitterHighlighting", { clear = true })

		local function start_highlighting(bufnr)
			local parser = parsers_by_filetype[vim.bo[bufnr].filetype]
			if parser and vim.treesitter.language.add(parser) then
				vim.treesitter.start(bufnr, parser)
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			group = group,
			pattern = vim.tbl_keys(parsers_by_filetype),
			callback = function(event)
				start_highlighting(event.buf)
			end,
		})

		local install_started = false
		local function install_parsers()
			if install_started or vim.fn.executable("tree-sitter") == 0 then
				return
			end

			install_started = true
			local parsers = vim.fn.uniq(vim.fn.sort(vim.tbl_values(parsers_by_filetype)))
			treesitter.install(parsers):await(vim.schedule_wrap(function(err)
				if err then
					vim.notify("Tree-sitter parser installation failed: " .. tostring(err), vim.log.levels.ERROR)
				end
				for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
					if vim.api.nvim_buf_is_loaded(bufnr) then
						start_highlighting(bufnr)
					end
				end
			end))
		end

		vim.api.nvim_create_autocmd("User", {
			group = group,
			pattern = "MasonToolsUpdateCompleted",
			callback = install_parsers,
		})
		vim.schedule(install_parsers)
	end,
}
