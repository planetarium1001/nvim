--╭──────────────╮
--│  Appearance  │
--╰──────────────╯

-- Theme
vim.cmd.colorscheme("catppuccin-nvim")

-- Border
vim.opt.winborder = "rounded"

-- Bufferline
vim.opt.termguicolors = true

-- Chars
vim.opt.list = true
vim.opt.listchars = {
	space = "·",
	eol = "↵",
	trail = "·",
	extends = "›",
	precedes = "‹",
	tab = "  ",
	nbsp = "␣",
}
vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
		vim.cmd([[
      syntax match MarkdownSoftBreak /  \+/ containedin=markdownLine
      highlight link MarkdownSoftBreak Whitespace
    ]])
	end,
})

vim.opt.signcolumn = "yes:1"

-- Diagnostic
vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.HINT] = "",
			[vim.diagnostic.severity.INFO] = "",
		},
		texthl = {
			[vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
			[vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
			[vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
			[vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
			[vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
			[vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
			[vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
		},
	},
	underline = false,
	virtual_text = { prefix = "●", spacing = 2 },
})
