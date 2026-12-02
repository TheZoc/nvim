return
{
	-- Plugin
	'mfussenegger/nvim-dap',

	config = function()
		local dap = require('dap')
		dap.adapters.lldb =
		{
			type = 'executable',
			command = 'lldb-dap',
			name = 'lldb'
		}
		dap.configurations.cpp =
		{
			{
				name = 'Launch',
				type = 'lldb',
				request = 'launch',
				program = function()
					return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
				end,
				cwd = '${workspaceFolder}',
				stopOnEntry = false,
				args = {},
			},
		}
		dap.configurations.c = dap.configurations.cpp

		-- Signs (Nerd Font: circle, dot-circle, ban, arrow-right)
		vim.fn.sign_define('DapBreakpoint', { text = '\u{f111}', texthl = 'DiagnosticError' })
		vim.fn.sign_define('DapBreakpointCondition', { text = '\u{f192}', texthl = 'DiagnosticError' })
		vim.fn.sign_define('DapBreakpointRejected', { text = '\u{f05e}', texthl = 'DiagnosticWarn' })
		vim.fn.sign_define('DapStopped', { text = '\u{f061}', texthl = 'DiagnosticOk', linehl = 'CursorLine' })

		-- Keymaps, Visual Studio layout
		-- Wezterm reports Shift+F1 as <F13>, and GUI frontends use <S-F1> (etc.)
		vim.keymap.set('n', '<F5>', dap.continue, { desc = 'Debug: Start/Continue' })
		vim.keymap.set('n', '<S-F5>', dap.terminate, { desc = 'Debug: Stop' })
		vim.keymap.set('n', '<F17>', dap.terminate, { desc = 'Debug: Stop' })
		vim.keymap.set('n', '<F9>', dap.toggle_breakpoint, { desc = 'Debug: Toggle breakpoint' })
		vim.keymap.set('n', '<F10>', dap.step_over, { desc = 'Debug: Step over' })
		vim.keymap.set('n', '<F11>', dap.step_into, { desc = 'Debug: Step into' })
		vim.keymap.set('n', '<S-F11>', dap.step_out, { desc = 'Debug: Step out' })
		vim.keymap.set('n', '<F23>', dap.step_out, { desc = 'Debug: Step out' })

		-- Keymaps, leader versions for systems that reserve the function keys
		vim.keymap.set('n', '<leader>dc', dap.continue, { desc = 'Start/Continue' })
		vim.keymap.set('n', '<leader>dx', dap.terminate, { desc = 'Stop' })
		vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = 'Toggle breakpoint' })
		vim.keymap.set('n', '<leader>dB', function() dap.set_breakpoint(vim.fn.input('Breakpoint condition: ')) end, { desc = 'Conditional breakpoint' })
		vim.keymap.set('n', '<leader>dn', dap.step_over, { desc = 'Step over (next)' })
		vim.keymap.set('n', '<leader>di', dap.step_into, { desc = 'Step into' })
		vim.keymap.set('n', '<leader>do', dap.step_out, { desc = 'Step out' })
	end
}
