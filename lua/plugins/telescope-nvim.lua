return
{
	-- Plugin
	'nvim-telescope/telescope.nvim',
	tag = 'v0.2.2',

	-- Dependencies
	dependencies = {
		'nvim-lua/plenary.nvim',
		{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release --target install' }
	},

	-- Configuration
	config = function()
		require('telescope').setup()
		require('telescope').load_extension('fzf')
		local builtin = require('telescope.builtin')

		vim.keymap.set('n', '<leader>ff', builtin.find_files, {desc = "Find Files"})
		vim.keymap.set('n', '<leader>fg', builtin.live_grep, {desc = 'Search local dir'})
		vim.keymap.set('n', '<leader>fw', builtin.grep_string, {desc = 'Search word under cursor'})
		vim.keymap.set('n', '<leader>fb', builtin.buffers, {desc = 'List open buffers'})
		vim.keymap.set('n', '<leader>fh', builtin.help_tags, {desc = 'Help Tags'})
		vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, {desc = 'Symbols in file'})
		vim.keymap.set('n', '<leader>fS', builtin.lsp_dynamic_workspace_symbols, {desc = 'Symbols in project'})
		vim.keymap.set('n', '<leader>fc', builtin.lsp_incoming_calls, {desc = 'Callers of this function'})
		vim.keymap.set('n', '<leader>fC', builtin.lsp_outgoing_calls, {desc = 'Calls made by this function'})
		vim.keymap.set('n', '<leader>fr', builtin.resume, {desc = 'Reopen last picker'})
		vim.keymap.set('n', '<leader><Space>', builtin.oldfiles, {desc = 'Recent Files'})
		vim.keymap.set('n', '<leader>en', function() builtin.find_files {cwd = vim.fn.stdpath("config") } end, {desc = 'Edit NeoVim config'})
	end
}
