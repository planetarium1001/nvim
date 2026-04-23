--╭──────────────╮
--│  catppuccin  │
--╰──────────────╯

return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	lazy = false,
	config = function()
		require("catppuccin").setup({
			transparent_background = true,
			float = {
				transparent = true,
			},
			term_colors = true,
			integrations = {
				notify = true,
				gitsigns = true,
				alpha = true,
				blink_cmp = {
					style = "bordered",
				},
				dropbar = {
					enabled = true,
					color_mode = true, -- enable color for kind's texts, not just kind's icons
				},
				gitsigns = {
					enabled = true,
					-- align with the transparent_background option by default
					transparent = false,
				},
				indent_blankline = {
					scope_color = "lavender",
				},
				mason = true,
				noice = true,
				overseer = true,
				symbols_outline = true,
				lsp_trouble = true,
				illuminate = {
					enabled = true,
					lsp = false,
				},
				which_key = true,
				lualine = {
					all = function(C)
						return {
							normal = {
								a = { bg = C.blue, fg = C.mantle, gui = "bold" },
								b = { bg = C.surface0, fg = C.blue },
								c = { bg = "NONE", fg = C.text },
							},

							insert = {
								a = { bg = C.green, fg = C.base, gui = "bold" },
								b = { bg = C.surface0, fg = C.green },
							},

							terminal = {
								a = { bg = C.green, fg = C.base, gui = "bold" },
								b = { bg = C.surface0, fg = C.green },
							},

							command = {
								a = { bg = C.peach, fg = C.base, gui = "bold" },
								b = { bg = C.surface0, fg = C.peach },
							},
							visual = {
								a = { bg = C.mauve, fg = C.base, gui = "bold" },
								b = { bg = C.surface0, fg = C.mauve },
							},
							replace = {
								a = { bg = C.red, fg = C.base, gui = "bold" },
								b = { bg = C.surface0, fg = C.red },
							},
							inactive = {
								a = { bg = "NONE", fg = C.blue },
								b = { bg = "NONE", fg = C.surface1, gui = "bold" },
								c = { bg = "NONE", fg = C.overlay0 },
							},
						}
					end,
				},
			},
		})
	end,
}
