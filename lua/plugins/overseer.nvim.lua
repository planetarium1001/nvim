--╭─────────────────╮
--│  overseer.nvim  │
--╰─────────────────╯

return {
	"stevearc/overseer.nvim",
	---@module 'overseer'
	---@type overseer.SetupOpts
	opts = {},
	keys = {
		{ "<leader>or", "<cmd>OverseerRun<CR>", desc = "Run task" },
		{ "<leader>ot", "<cmd>OverseerToggle<CR>", desc = "Toggle task list" },
	},
	config = function()
		local overseer = require("overseer")
		overseer.setup()
		overseer.register_template({
			name = "C Compile and Run",
			desc = "Build and run current C file",
			filetype = "c",
			builder = function()
				local file = vim.fn.expand("%")
				local bin = vim.fn.expand("%:r")
				return {
					cmd = "cc",
					args = { file, "-o", bin },
				}
			end,
		})

		overseer.register_template({
			name = "C Run Executable",
			desc = "Run compiled C program",
			filetype = "c",
			builder = function()
				local bin = vim.fn.expand("%:r")
				return { cmd = bin }
			end,
		})
	end,
}
