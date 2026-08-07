--╭──────────────╮
--│  alpha-nvim  │
--╰──────────────╯

return {
	"goolord/alpha-nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		-- Use nvim-web-devicons
		local startify = require("alpha.themes.startify")
		-- available: devicons, mini, default is mini
		-- if provider not loaded and enabled is true, it will try to use another provider
		startify.file_icons.provider = "devicons"
		require("alpha").setup(startify.config)

		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		-- Set header
		dashboard.section.header.val = {
			"                                                    ",
			" ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
			" ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
			" ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
			" ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
			" ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
			" ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
			"                                                    ",
		}

		-- Set menu
		dashboard.section.buttons.val = {
			dashboard.button("w", "  > Ne(w) file", ":ene <BAR> startinsert <CR>"),
			dashboard.button("f", "󰈞  > (f)ind file", ":cd ~ | Telescope find_files<CR>"),
			dashboard.button("r", "  > (r)ecent", ":Telescope oldfiles<CR>"),
			dashboard.button("s", "  > (s)ettings", ":Oil ~/.config/nvim/<CR>"),
			dashboard.button("l", "󰒲  > (l)azy", ":Lazy<CR>"),
			dashboard.button("a", "󰆧  > M(a)son", ":Mason<CR>"),
			dashboard.button("q", "󰅙  > (q)uit", ":qa<CR>"),
		}

		alpha.setup(dashboard.opts)
	end,
}
