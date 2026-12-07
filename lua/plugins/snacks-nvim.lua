return
{
	-- Plugin
	'folke/snacks.nvim',
	priority = 1000,
	lazy = false,

	-- Options
	---@type snacks.Config
	opts = {
		picker = { enabled = true },
	},

	-- Configuration
	config = function(_, opts)
		local snacks = require('snacks')
		snacks.setup(opts)
		local picker = snacks.picker

		-- Same letters as the Telescope bindings on <leader>f, to compare both
		vim.keymap.set('n', '<leader>pp', function() picker.smart() end, { desc = 'Smart (buffers, recent, files)' })
		vim.keymap.set('n', '<leader>pf', function() picker.files() end, { desc = 'Find Files' })
		vim.keymap.set('n', '<leader>pg', function() picker.grep() end, { desc = 'Search local dir' })
		vim.keymap.set('n', '<leader>pw', function() picker.grep_word() end, { desc = 'Search word under cursor' })
		vim.keymap.set('n', '<leader>pb', function() picker.buffers() end, { desc = 'List open buffers' })
		vim.keymap.set('n', '<leader>po', function() picker.recent() end, { desc = 'Recent Files (old files)' })
		vim.keymap.set('n', '<leader>ph', function() picker.help() end, { desc = 'Help Tags' })
		vim.keymap.set('n', '<leader>ps', function() picker.lsp_symbols() end, { desc = 'Symbols in file' })
		vim.keymap.set('n', '<leader>pS', function() picker.lsp_workspace_symbols() end, { desc = 'Symbols in project' })
		vim.keymap.set('n', '<leader>pc', function() picker.lsp_incoming_calls() end, { desc = 'Callers of this function' })
		vim.keymap.set('n', '<leader>pC', function() picker.lsp_outgoing_calls() end, { desc = 'Calls made by this function' })
		vim.keymap.set('n', '<leader>pr', function() picker.resume() end, { desc = 'Reopen last picker' })
	end
}
