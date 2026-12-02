return
{
	-- Plugin
	'catgoose/nvim-colorizer.lua',
	event = "BufReadPre",

	-- Options
	opts = {
		filetypes = {
			'*',
			-- Colour names clash with identifiers and comments in C and C++,
			-- and colours are usually written there as 0xAARRGGBB literals
			c = { parsers = { names = { enable = false }, hex = { aarrggbb = true } } },
			cpp = { parsers = { names = { enable = false }, hex = { aarrggbb = true } } },
		},
	},
}
