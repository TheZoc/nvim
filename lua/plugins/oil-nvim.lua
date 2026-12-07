return
{
	-- Plugin
	'stevearc/oil.nvim',
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,

	-- Dependencies
	dependencies = { "nvim-mini/mini.icons" },

	-- Opts
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		-- Deleted files go to the recycle bin instead of being removed
		delete_to_trash = true,

		-- Refresh the listing when files change on disk (builds, git checkouts)
		watch_for_changes = true,

		view_options = {
			-- Show dotfiles such as .clang-format, .clang-tidy and .clangd
			show_hidden = true,
			is_always_hidden = function(name)
				local always_hidden = {
					['.cache'] = true,
					['.git'] = true,
					['.svn'] = true,
					['.vs'] = true,
					['__pycache__'] = true,
				}
				return always_hidden[name] == true
			end,
		},

		-- Keymaps that only exist inside an oil window, added to the defaults (see g?)
		keymaps = {
			['yp'] = { 'actions.copy_entry_path', mode = 'n', desc = 'Copy path of entry' },
		},
	},

	-- Configuration
	config = function(_, opts)
		require("oil").setup(opts)

		vim.keymap.set('n', '<leader>fd', "<CMD>Oil<CR>", {desc = "Open Directory"})
		vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
	end
}
