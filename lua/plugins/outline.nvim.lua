--╭────────────────╮
--│  outline.nvim  │
--╰────────────────╯

return {
	"hedyhli/outline.nvim",
	lazy = true,
	cmd = { "Outline", "OutlineOpen" },
	keys = {
		{ "<leader>o", "<cmd>Outline!<CR>", desc = "Toggle outline(keep cursor stay)" },
		{ "<leader>O", "<cmd>Outline<CR>", desc = "Toggle outline(move cursor to outline)" },
	},
	config = function()
		require("outline").setup()
		local outline = require("outline")
		vim.api.nvim_create_autocmd({ "QuitPre" }, {
			callback = function()
				if outline.is_open() then
					outline.close()
				end
			end,
		})
	end,
}
