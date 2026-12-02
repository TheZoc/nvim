-- Be sure to load this file before everything else!

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Enable Nerd Font for Maple Mono NF CN
vim.g.have_nerd_font = true

-- enable true color support
vim.opt.termguicolors = true

vim.opt.backspace = { 'start', 'eol', 'indent' }
vim.opt.showcmd = true
vim.opt.laststatus = 2
vim.opt.cursorline = true
vim.opt.cursorlineopt = 'line'
vim.opt.cursorline = true

-- Monimum amount of lines to leave before and after the cursor
vim.opt.scrolloff = 7

-- Enable mouse
vim.opt.mouse = 'a'

-- Enable OS clipboard
vim.opt.clipboard = 'unnamedplus'

-- Don't show the mode as we configure lualine.nvim to display it
vim.opt.showmode = false

-- Enable break indent - preserve identation level when line wraps
vim.opt.breakindent = true

-- Save undo history between sessions
vim.opt.undofile = true

-- Identation config
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

-- Line number config
vim.opt.number = true
vim.opt.relativenumber = true
-- vim.opt.signcolumn = "number"

-- Ignore search case
vim.opt.ignorecase = true

-- Make the search Case Sensitive if the searched term include capital letters
vim.opt.smartcase = true

-- Always display the signcolumn, for debugging purposes
vim.opt.signcolumn = 'yes'

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-guide-options`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '▫', nbsp = '␣', multispace = '·' }

-- When using :%s/a/b/ substitutions, display the matching and replacement while being typed
vim.opt.inccommand = 'split'

-- set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true

-- Hide search results highlighting
vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>', { desc = 'Hide search highlight' })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Hide search highlight' })

-- Diagnostics
vim.keymap.set('n', '<leader>xx', vim.diagnostic.open_float, { desc = 'Show diagnostic under cursor' })
vim.keymap.set('n', '<leader>xq', vim.diagnostic.setqflist, { desc = 'All diagnostics to quickfix list' })
vim.keymap.set('n', '<leader>xl', vim.diagnostic.setloclist, { desc = 'Buffer diagnostics to location list' })

-- lsp
vim.keymap.set('n', '<F12>', '<cmd>lua vim.lsp.buf.definition()<CR>', { desc = 'Go to definition' })
vim.keymap.set({ 'n', 'x' }, '<leader>cf', function() vim.lsp.buf.format({ async = true }) end, { desc = 'Format buffer or selection' })
vim.keymap.set('n', '<leader>ch', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, { desc = 'Toggle inlay hints' })

-- clangd only: toggle between source and header
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client and client.name == 'clangd' then
			vim.keymap.set('n', '<A-o>', '<cmd>LspClangdSwitchSourceHeader<CR>', { buffer = args.buf, desc = 'Toggle source/header' })
			vim.keymap.set('n', '<leader>o', '<cmd>LspClangdSwitchSourceHeader<CR>', { buffer = args.buf, desc = 'Toggle source/header' })
		end
	end,
})

-- Highlighed yanked word/line/block
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({ timeout=300 })
	end,
})

vim.diagnostic.config {
	severity_sort = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN] = " ",
			[vim.diagnostic.severity.INFO] = " ",
			[vim.diagnostic.severity.HINT] = " ",
		},
	},
}
