return
{
	-- Plugin
	'stevearc/quicker.nvim',

	-- Load when a quickfix/location list window opens, or on the keys below
	ft = 'qf',

	-- Options
	---@module 'quicker'
	---@type quicker.SetupOptions
	opts = {
		-- Keymaps that only exist inside the quickfix/location list window
		keys = {
			{ '>', function() require('quicker').expand({ before = 2, after = 2, add_to_existing = true }) end, desc = 'Expand quickfix context' },
			{ '<', function() require('quicker').collapse() end, desc = 'Collapse quickfix context' },
		},
	},

	keys = {
		{ '<leader>q', function() require('quicker').toggle() end, desc = 'Toggle quickfix list' },
		{ '<leader>l', function() require('quicker').toggle({ loclist = true }) end, desc = 'Toggle location list' },
	},
}
