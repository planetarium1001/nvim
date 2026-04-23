--╭────────────────╮
--│  lualine.nvim  │
--╰────────────────╯

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local oil = {
			sections = {
				lualine_a = {
					function()
						return "Oil "
					end,
				},
			},
			filetypes = { "oil" },
		}
		require("lualine").setup({
			options = {
				theme = "catppuccin-nvim",
				component_separators = "",
				section_separators = "",
				disabled_filetypes = {
					statusline = { "alpha" },
					winbar = {},
				},
				globalstatus = true,
			},

			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = {
					{
						"filename",
						newfile_status = true,
					},
				},
				lualine_x = {
					{
						"lsp_status",
						symbols = {
							separator = " & ",
						},
					},
					{
						"encoding",
						show_bomb = true,
					},
					"fileformat",
					{
						"filetype",
						icon_only = true,
					},
				},
				lualine_y = { "progress", "searchcount" },
				lualine_z = { "selectioncount", "location" },
			},

			extensions = { oil, "lazy", "mason", "overseer", "trouble" },
		})
	end,
}
