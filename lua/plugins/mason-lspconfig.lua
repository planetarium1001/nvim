--╭────────────────────────╮
--│  mason-lspconfig.nvim  │
--╰────────────────────────╯

return {
	"mason-org/mason-lspconfig.nvim",
	opts = {
		ensure_installed = {
			"clangd",
			"bashls",
			"basedpyright",
			"lua_ls",
		},
	},
	dependencies = {
		"mason-org/mason.nvim",
		"neovim/nvim-lspconfig",
	},
}
