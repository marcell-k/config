local map = vim.keymap.set

--- Buffer navigation ---
map("n", "<C-n>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<C-b>", "<cmd>bprev<cr>", { desc = "Prev Buffer" })

--- Indent (Option+l / Option+h) ---
-- map("n", "˚", ">>", { desc = "Indent" })
-- map("n", "ķ", "<<", { desc = "Unindent" })
-- map("i", "•", "<C-t>", { desc = "Indent" })
-- map("i", "ķ", "<C-d>", { desc = "Unindent" })

--- Show diagnostic float ---
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Show Diagnostic" })

--- Disable arrow keys ---
for _, mode in ipairs({ "n", "i", "v", "x" }) do
	for _, arrow in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
		map(mode, arrow, "<Nop>", { desc = "Disabled - Use hjkl!" })
	end
end
