return
{
	-- Plugin
	'Civitasv/cmake-tools.nvim',

	-- Dependencies
	dependencies = {
		'nvim-lua/plenary.nvim',
	},

	-- Options
	opts = {
		cmake_compile_commands_options = {
			action = 'lsp',
		},
		cmake_dap_configuration = {
			name = 'Launch',
			type = 'lldb',
			request = 'launch',
			stopOnEntry = false,
			runInTerminal = false,
			console = "internalConsole",
		},
	},

	-- Configuration
	config = function(_, opts)
		require('cmake-tools').setup(opts)

		vim.keymap.set('n', '<F7>', '<cmd>CMakeBuild<CR>', { desc = 'CMake: Build' })
		vim.keymap.set('n', '<leader>mg', '<cmd>CMakeGenerate<CR>', { desc = 'Generate (configure)' })
		vim.keymap.set('n', '<leader>mb', '<cmd>CMakeBuild<CR>', { desc = 'Build' })
		vim.keymap.set('n', '<leader>mr', '<cmd>CMakeRun<CR>', { desc = 'Run' })
		vim.keymap.set('n', '<leader>md', '<cmd>CMakeDebug<CR>', { desc = 'Debug' })
		vim.keymap.set('n', '<leader>mt', '<cmd>CMakeSelectBuildTarget<CR>', { desc = 'Select build target' })
		vim.keymap.set('n', '<leader>ml', '<cmd>CMakeSelectLaunchTarget<CR>', { desc = 'Select launch target' })
		vim.keymap.set('n', '<leader>mv', '<cmd>CMakeSelectBuildType<CR>', { desc = 'Select build type (variant)' })
		vim.keymap.set('n', '<leader>mx', '<cmd>CMakeStopExecutor<CR>', { desc = 'Stop build' })
	end
}
