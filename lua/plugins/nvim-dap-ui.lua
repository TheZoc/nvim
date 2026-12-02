return
{
	-- Plugin
	"rcarriga/nvim-dap-ui",

	-- Configuration
	config = function()
		local dap, dapui = require('dap'), require('dapui')
		dapui.setup()

		-- Open the panels when a debug session starts and close them when it ends
		dap.listeners.before.attach.dapui_config = function() dapui.open() end
		dap.listeners.before.launch.dapui_config = function() dapui.open() end
		dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
		dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

		vim.keymap.set('n', '<leader>du', dapui.toggle, { desc = 'Toggle debug panels' })
	end,

	-- Dependencies
	dependencies = {
		"mfussenegger/nvim-dap",
		"nvim-neotest/nvim-nio"
	}
}
