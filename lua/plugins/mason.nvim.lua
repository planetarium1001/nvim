--╭──────────────╮
--│  mason.nvim  │
--╰──────────────╯

return {
	"mason-org/mason.nvim",
	event = { "BufReadPost", "BufNewFile", "VimEnter" },
	opts = {
		ui = {
			icons = {
				package_installed = "✓",
				package_pending = "➜",
				package_uninstalled = "✗",
			},
		},
	},
	config = function(_, opts)
		require("mason").setup(opts)
		local mr = require("mason-registry")
		local formatters = {
			"clang-format",
			"ruff",
			"stylua",
			"shfmt",
		}

		for _, pkg_name in ipairs(formatters) do
			local pkg = mr.get_package(pkg_name)
			if not pkg:is_installed() then
				pkg:install()
			end
		end
	end,
}
