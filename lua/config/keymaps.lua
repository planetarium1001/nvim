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

vim.keymap.set({ "i" }, "<S-Enter>", "<C-o>o", { silent = true, desc = "Fast Enter in Insert Mode" })

vim.keymap.set({ "n" }, "<Leader>bn", ":bnext<CR>", { silent = true, desc = "Move to the next buffer." })
vim.keymap.set({ "n" }, "<Leader>bN", ":bprevious<CR>", { silent = true, desc = "Move to the previous buffer." })

-- vim.keymap.set({ "n", "v", "x" }, "m", "h", { remap = false, desc = "movement left" })
-- vim.keymap.set({ "n", "v", "x" }, "n", "j", { remap = false, desc = "movement down" })
-- vim.keymap.set({ "n", "v", "x" }, "e", "k", { remap = false, desc = "movement up" })
-- vim.keymap.set({ "n", "v", "x" }, "i", "l", { remap = false, desc = "movement right" })
--
-- vim.keymap.set({ "n", "v", "x" }, "M", "H", { remap = false })
-- vim.keymap.set({ "n", "v", "x" }, "N", "J", { remap = false })
-- vim.keymap.set({ "n", "v", "x" }, "E", "K", { remap = false })
-- vim.keymap.set({ "n", "v", "x" }, "I", "L", { remap = false })
--
-- vim.keymap.set({ "n", "v", "x" }, "h", "n", { remap = false })
-- vim.keymap.set({ "n", "v", "x" }, "H", "N", { remap = false })
--
-- vim.keymap.set({ "n", "v", "x" }, "l", "i", { remap = false, desc = "Insert" })
-- vim.keymap.set({ "n", "v", "x" }, "L", "I", { remap = false, desc = "Insert" })
--
-- vim.keymap.set({ "n", "v", "x" }, "k", "e", { remap = false })
-- vim.keymap.set({ "n", "v", "x" }, "K", "E", { remap = false })
--
-- vim.keymap.set({ "n", "v", "x" }, "j", "m", { remap = false })
-- vim.keymap.set({ "n", "v", "x" }, "J", "M", { remap = false })
