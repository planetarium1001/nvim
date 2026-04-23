--╭───────────────────╮
--│  bufferline.nvim  │
--╰───────────────────╯

return {
	"akinsho/bufferline.nvim",
	after = "catppuccin",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		require("bufferline").setup({
			highlights = require("catppuccin.special.bufferline").get_theme(),
			options = {
				numbers = function(opts)
					return string.format("%s·", opts.raise(opts.ordinal))
				end,
				color_icons = true,
				separator_style = "thick",
				diagnostics = "nvim_lsp",
				diagnostics_indicator = function(count, level, diagnostics_dict, context)
					local icon = level:match("error") and " " or " "
					return " " .. icon .. count
				end,
				offsets = {
					{
						filetype = "Outline",
						text = " Outline",
						text_align = "left",
						separator = true,
					},
				},
			},
		})
	end,
}
