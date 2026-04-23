--╭────────────────╮
--│  oil-git.nvim  │
--╰────────────────╯

return {
	"malewicz1337/oil-git.nvim",
	dependencies = { "stevearc/oil.nvim" },
	config = function()
		require("oil-git").setup({
			highlights = {
				OilGitAdded = { fg = "#a6e3a1" },
				OilGitModifiedStaged = { fg = "#f9e2af" },
				OilGitModifiedUnstaged = { fg = "#f5c2e7" },
				OilGitRenamed = { fg = "#cba6f7" },
				OilGitDeleted = { fg = "#f38ba8" },
				OilGitCopied = { fg = "#cba6f7" },
				OilGitConflict = { fg = "#fab387" },
				OilGitUntracked = { fg = "#89b4fa" },
				OilGitIgnored = { fg = "#6c7086" },
			},
		})
	end,
}
