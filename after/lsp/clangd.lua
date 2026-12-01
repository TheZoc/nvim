-- filetypes and root_markers come from nvim-lspconfig's defaults.
-- This file lives in after/ so anything set here overrides those defaults.
return {
	cmd = {
		-- see clangd --help-hidden
		'clangd',
		-- by default, clang-tidy use -checks=clang-diagnostic-*,clang-analyzer-*
		-- to add more checks, create .clang-tidy file in the root directory
		-- and add Checks key, see https://clang.llvm.org/extra/clang-tidy/
		"--clang-tidy",
		"--completion-style=bundled",
		"--header-insertion=iwyu",
	},
}
