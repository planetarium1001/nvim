--╭─────────────────────────╮
--│  indent-blankline.nvim  │
--╰─────────────────────────╯

return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	---@module "ibl"
	---@type ibl.config
	config = function()
		require("ibl").setup({
			indent = {
				char = "┆",
				tab_char = "┆",
				-- char = "│",
				-- tab_char = "│",
			},
			scope = {
				char = "│",
				-- char = "┃",
				highlight = "IblScope",
				show_start = true,
				show_end = true,
			},
			whitespace = {
				remove_blankline_trail = true,
			},
			exclude = {
				filetypes = {
					"help",
					"lazy",
					"mason",
					"NvimTree",
					"telescope",
					"dashboard",
				},
			},
		})
	end,
}
