return
{
	-- Plugin
	'nvim-treesitter/nvim-treesitter',
	lazy = false,
	branch = 'main',
	build = ":TSUpdate",
	
	-- Dependencies
	dependencies = {
		'HiPhish/rainbow-delimiters.nvim',
		-- 'romgrk/nvim-treesitter-context',
	},

	-- Configuration
	config = function()
		-- Installation snippet from: https://www.reddit.com/r/neovim/comments/1kuj9xm/comment/mu6acjr/
		local ensureInstalled = { "c", "cmake", "cpp", "lua", "markdown", "markdown_inline", "python", "regex", "vim", "vimdoc" }
		local alreadyInstalled = require("nvim-treesitter").get_installed()
		local parsersToInstall = vim.iter(ensureInstalled)
			:filter(function(parser) return not vim.tbl_contains(alreadyInstalled, parser) end)
			:totable()
		require("nvim-treesitter").install(parsersToInstall)

		-- When opening a file whose filetype has an installed parser, start the
		-- corresponding highlighter (nvim-treesitter no longer does this by itself)
		vim.api.nvim_create_autocmd('FileType', {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if lang and vim.treesitter.language.add(lang) then
					vim.treesitter.start(args.buf, lang)
				end
			end,
		})
	end
}
