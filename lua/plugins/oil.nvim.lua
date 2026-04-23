--╭────────────╮
--│  oil.nvim  │
--╰────────────╯

return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {},
	-- Optional dependencies
	-- dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	lazy = false,
	config = function()
		vim.keymap.set("n", "_", "<CMD>Oil<CR>", { desc = "Open parent directory" })
		vim.keymap.set("n", "-", "<CMD>Oil --float<CR>", { desc = "Open parent directory in float mode" })

		-- Declare a global function to retrieve the current directory
		function _G.get_oil_winbar()
			local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
			local dir = require("oil").get_current_dir(bufnr)
			if dir then
				return vim.fn.fnamemodify(dir, ":~")
			else
				-- If there is no current directory (e.g. over ssh), just show the buffer name
				return vim.api.nvim_buf_get_name(0)
			end
		end

		local detail = false

		require("oil").setup({
			default_file_explorer = true,
			watch_for_changes = false,
			win_options = {
				signcolumn = "yes:2",
				winbar = "%!v:lua.get_oil_winbar()",
			},
			float = {
				border = "rounded",
				win_options = {
					winblend = 0,
				},
				get_win_title = function(winid)
					return "  Oil Explorer "
				end,
				override = function(config)
					config["title"] = ""
					config["title_pos"] = "center"
					return config
				end,
			},
			keymaps = {
				["gd"] = {
					desc = "Toggle file detail view",
					callback = function()
						detail = not detail
						if detail then
							require("oil").set_columns({ "icon", "permissions", "size", "mtime" })
						else
							require("oil").set_columns({ "icon" })
						end
					end,
				},
				["<Esc>"] = { "actions.close", mode = "n" },
				["."] = { "actions.toggle_hidden", mode = "n" },
				["?"] = { "actions.show_help", mode = "n" },
			},
		})
	end,
}
