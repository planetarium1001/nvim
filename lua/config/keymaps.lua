--╭───────────╮
--│  Keymaps  │
--╰───────────╯

vim.keymap.set(
	{ "n", "v", "x" },
	"j",
	"v:count == 0 ? 'gj' : 'j'",
	{ expr = true, silent = true, desc = "Move cursor down" }
)
vim.keymap.set(
	{ "n", "v", "x" },
	"k",
	"v:count == 0 ? 'gk' : 'k'",
	{ expr = true, silent = true, desc = "Move cursor up" }
)
