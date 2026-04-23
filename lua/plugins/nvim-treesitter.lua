--╭───────────────────╮
--│  nvim-treesitter  │
--╰───────────────────╯

return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	opts = {
		ensure_installed = {
			"python",
			"lua",
			"sh",
			"markdown",
			"json",
			"html",
			"fish",
			"c",
			"cpp",
		},
		highlight = { enable = true },
	},
}
