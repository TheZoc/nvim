return
{
	-- Plugin
	'catppuccin/nvim',
	name = 'catppuccin',
	lazy = false,
	priority = 0xFFFF,

	-- Options
	opts = {
		flavour = 'mocha', -- latte, frappe, macchiato, mocha
	},

	-- Configuration
	config = function(_, opts)
		require('catppuccin').setup(opts)
		vim.cmd.colorscheme('catppuccin-nvim')
	end
}
