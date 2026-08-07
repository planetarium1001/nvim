--╭────────────────────╮
--│  multicursor.nvim  │
--╰────────────────────╯

return {
	"jake-stewart/multicursor.nvim",
	branch = "1.0",
	config = function()
		local mc = require("multicursor-nvim")
		mc.setup()

		local map = vim.keymap.set
		local opts = { noremap = true, silent = true }

		-- Line cursor: add/skip above/below
		map({ "n", "x" }, "<up>", function()
			mc.lineAddCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Add cursor above" }))
		map({ "n", "x" }, "<down>", function()
			mc.lineAddCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Add cursor below" }))
		map({ "n", "x" }, "<leader><up>", function()
			mc.lineSkipCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Skip cursor above" }))
		map({ "n", "x" }, "<leader><down>", function()
			mc.lineSkipCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Skip cursor below" }))

		-- Match cursor: add/skip next/prev
		map({ "n", "x" }, "<leader>n", function()
			mc.matchAddCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Match next occurrence" }))
		map({ "n", "x" }, "<leader>s", function()
			mc.matchSkipCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Skip next occurrence" }))
		map({ "n", "x" }, "<leader>N", function()
			mc.matchAddCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Match previous occurrence" }))
		map({ "n", "x" }, "<leader>S", function()
			mc.matchSkipCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Skip previous occurrence" }))
		map(
			{ "n", "x" },
			"<leader>A",
			mc.matchAllAddCursors,
			vim.tbl_extend("force", opts, { desc = "Match all occurrences" })
		)

		-- Mouse support for multicursor
		map("n", "<c-leftmouse>", mc.handleMouse, vim.tbl_extend("force", opts, { desc = "Add cursor with mouse" }))
		map("n", "<c-leftdrag>", mc.handleMouseDrag, vim.tbl_extend("force", opts, { desc = "Drag to add cursors" }))
		map(
			"n",
			"<c-leftrelease>",
			mc.handleMouseRelease,
			vim.tbl_extend("force", opts, { desc = "Release mouse cursor" })
		)

		-- Cursor core: toggle/duplicate/restore
		map({ "n", "x" }, "<c-q>", mc.toggleCursor, vim.tbl_extend("force", opts, { desc = "Toggle cursor enable" }))
		map(
			{ "n", "x" },
			"<leader><c-q>",
			mc.duplicateCursors,
			vim.tbl_extend("force", opts, { desc = "Duplicate cursors" })
		)
		map("n", "<leader>gv", mc.restoreCursors, vim.tbl_extend("force", opts, { desc = "Restore last cursors" }))

		-- Cursor align
		map("n", "<leader>a", mc.alignCursors, vim.tbl_extend("force", opts, { desc = "Align all cursors" }))

		-- Visual selection: split/match/insert/append
		map("x", "S", mc.splitCursors, vim.tbl_extend("force", opts, { desc = "Split selection by regex" }))
		map("x", "M", mc.matchCursors, vim.tbl_extend("force", opts, { desc = "Match cursors in selection" }))
		map("x", "I", mc.insertVisual, vim.tbl_extend("force", opts, { desc = "Insert at start of lines" }))
		map("x", "A", mc.appendVisual, vim.tbl_extend("force", opts, { desc = "Append at end of lines" }))

		-- Visual selection: transpose text
		map("x", "<leader>t", function()
			mc.transposeCursors(1)
		end, vim.tbl_extend("force", opts, { desc = "Transpose text forward" }))
		map("x", "<leader>T", function()
			mc.transposeCursors(-1)
		end, vim.tbl_extend("force", opts, { desc = "Transpose text backward" }))

		-- Numeric sequence: increment/decrement
		map(
			{ "n", "x" },
			"g<c-a>",
			mc.sequenceIncrement,
			vim.tbl_extend("force", opts, { desc = "Increment numeric sequence" })
		)
		map(
			{ "n", "x" },
			"g<c-x>",
			mc.sequenceDecrement,
			vim.tbl_extend("force", opts, { desc = "Decrement numeric sequence" })
		)

		-- Search based: add/skip/all cursors
		map("n", "<leader>/n", function()
			mc.searchAddCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Add cursor to next search match" }))
		map("n", "<leader>/N", function()
			mc.searchAddCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Add cursor to previous search match" }))
		map("n", "<leader>/s", function()
			mc.searchSkipCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Skip next search match" }))
		map("n", "<leader>/S", function()
			mc.searchSkipCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Skip previous search match" }))
		map(
			"n",
			"<leader>/A",
			mc.searchAllAddCursors,
			vim.tbl_extend("force", opts, { desc = "Add cursor to all search matches" })
		)

		-- Operator pending: add cursor to range (e.g. gaip, gasiw)
		map(
			{ "n", "x" },
			"ga",
			mc.addCursorOperator,
			vim.tbl_extend("force", opts, { desc = "Add cursors to operator range" })
		)
		map({ "n", "x" }, "<leader>m", mc.operator, vim.tbl_extend("force", opts, { desc = "Custom match operator" }))

		-- LSP diagnostic: add/skip cursors
		map({ "n", "x" }, "]d", function()
			mc.diagnosticAddCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Add cursor to next diagnostic" }))
		map({ "n", "x" }, "[d", function()
			mc.diagnosticAddCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Add cursor to previous diagnostic" }))
		map({ "n", "x" }, "]s", function()
			mc.diagnosticSkipCursor(1)
		end, vim.tbl_extend("force", opts, { desc = "Skip next diagnostic" }))
		map({ "n", "x" }, "[S", function()
			mc.diagnosticSkipCursor(-1)
		end, vim.tbl_extend("force", opts, { desc = "Skip previous diagnostic" }))
		-- map({ "n", "x" }, "md", function()
		-- 	mc.diagnosticMatchCursors({ severity = vim.diagnostic.severity.ERROR })
		-- end, vim.tbl_extend("force", opts, { desc = "Add cursors to errors in range" }))

		-- Multicursor layer keymaps (only active when cursors enabled)
		mc.addKeymapLayer(function(layerSet)
			layerSet(
				{ "n", "x" },
				"<left>",
				mc.prevCursor,
				vim.tbl_extend("force", opts, { desc = "Select previous cursor" })
			)
			layerSet(
				{ "n", "x" },
				"<right>",
				mc.nextCursor,
				vim.tbl_extend("force", opts, { desc = "Select next cursor" })
			)
			layerSet(
				{ "n", "x" },
				"<leader>x",
				mc.deleteCursor,
				vim.tbl_extend("force", opts, { desc = "Delete main cursor" })
			)
			layerSet("n", "<esc>", function()
				if not mc.cursorsEnabled() then
					mc.enableCursors()
				else
					mc.clearCursors()
				end
			end, vim.tbl_extend("force", opts, { desc = "Clear or enable cursors" }))
		end)

		-- Highlight groups
		local set_hl = vim.api.nvim_set_hl
		set_hl(0, "MultiCursorCursor", { reverse = true })
		set_hl(0, "MultiCursorVisual", { link = "Visual" })
		set_hl(0, "MultiCursorSign", { link = "SignColumn" })
		set_hl(0, "MultiCursorMatchPreview", { link = "Search" })
		set_hl(0, "MultiCursorDisabledCursor", { reverse = true })
		set_hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
		set_hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
	end,
}
