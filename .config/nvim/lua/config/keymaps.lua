--- Keymaps ---

--- Write, Quit, Wrap, Set Cursor Column, & Source ---
vim.keymap.set("n", "<space>w", "<cmd>w<CR>", { desc = "Write file" })
vim.keymap.set("n", "<space>z", "<cmd>set wrap!<CR>", { desc = "Toggle wrap" })

--- Buffers ---
vim.keymap.set("n", "<space>q", "<cmd>qall<CR>", { desc = "Quit all" })
vim.keymap.set("n", "<space>x", "<cmd>xall<CR>", { desc = "Write all and quit" })
vim.keymap.set("n", "<space>b", "<cmd>bd<CR>", { desc = "Delete buffer" })
vim.keymap.set("n", "<space><space>ho", function()
	require("mini.bufremove").delete()
end, { desc = "Close buffer, keep split" })
vim.keymap.set("n", "<space><space>bf", "<cmd>bd!<CR>", { desc = "Force delete buffer" })
vim.keymap.set("n", "<space><space>qf", "<cmd>qall!<CR>", { desc = "Force quit all" })
vim.keymap.set("n", "<space><space>f", function()
	local path = vim.fn.fnamemodify(vim.fn.expand("%:p"), ":~")
	if path == "" then
		return vim.notify("No file path", vim.log.levels.WARN)
	end
	vim.fn.setreg("+", path)
	vim.notify("Copied " .. path)
end, { desc = "Copy file path" })

--- Windows ---
vim.keymap.set("n", "<space>u", "<C-w>", { desc = "Window commands" })
vim.keymap.set("n", "<space>h", "<C-w>", { desc = "Window commands" })

--- Terminal ---
vim.keymap.set("t", "<esc><esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

--- Diagnostics Float ---
vim.keymap.set("n", "<space>d", "<cmd>lua vim.diagnostic.open_float()<CR>", { desc = "Diagnostics float" })

--- Diagnostics Inline ---
vim.keymap.set("n", "<space><space>td", function()
	local enabled = vim.diagnostic.is_enabled()
	vim.diagnostic.enable(not enabled)
	vim.notify("Diagnostics: globally " .. (enabled and "OFF" or "ON"))
end, { desc = "Toggle diagnostics globally" })

vim.keymap.set("n", "<space><space>btd", function()
	local filter = { bufnr = 0 }
	local enabled = vim.diagnostic.is_enabled(filter)
	vim.diagnostic.enable(not enabled, filter)
	vim.notify("Diagnostics: " .. (enabled and "OFF" or "ON") .. " for this buffer")
end, { desc = "Toggle diagnostics for current buffer" })

--- Spell-check Dictionaries (ltex + codebook) ---
vim.keymap.set("n", "<space><space>a", function()
	require("config.dict-add").add(false)
end, { desc = "Add word to dictionaries (lowercase + cased)" })
vim.keymap.set("n", "<space><space>A", function()
	require("config.dict-add").add(true)
end, { desc = "Add word to dictionaries (exact spelling)" })
vim.keymap.set("n", "<space><space>ts", function()
	require("config.ltex-filter").toggle()
end, { desc = "Toggle ltex spelling loose/strict for buffer" })
vim.keymap.set("n", "<space><space>tm", function()
	require("config.md-math").toggle()
end, { desc = "Toggle markdown math (latex) highlighting for buffer" })
vim.keymap.set("n", "<space><space>tl", function()
	require("config.md-loose").toggle()
end, { desc = "Toggle markdownlint loose/strict for buffer" })
vim.api.nvim_create_user_command("LtexMode", function()
	local mode, why = require("config.ltex-filter").mode()
	vim.notify("ltex spelling: " .. mode .. " (" .. why .. ")")
end, { desc = "Show ltex spelling mode for buffer" })

--- Edit Specific Files (private, tracked in yadm-private) ---
pcall(require, "config.private.files")

--- Comments ---
vim.api.nvim_set_keymap("n", "<space>gc", "gcc", { noremap = false, silent = true })
vim.api.nvim_set_keymap("n", "<space>p.", "gcc", { noremap = false, silent = true })
vim.api.nvim_set_keymap("v", "<space>gc", "gc", { noremap = false, silent = true })
vim.api.nvim_set_keymap("v", "<space>p.", "gc", { noremap = false, silent = true })

--- Markdown ---
local function insert_to_do()
	if vim.bo.filetype == "markdown" then
		local row = vim.api.nvim_win_get_cursor(0)[1]

		vim.api.nvim_buf_set_lines(0, row, row, false, { "- [ ] " })
		vim.api.nvim_win_set_cursor(0, { row + 1, 0 })
		vim.cmd("startinsert!")
	else
		print("Not a markdown file")
	end
end
vim.keymap.set("n", "<space>ue", function()
	insert_to_do()
end, { desc = "Insert to-do item" })
vim.keymap.set("n", "<space>ht", function()
	insert_to_do()
end, { desc = "Insert to-do item" })

--- Markdown Date ---
vim.keymap.set("n", "<space><space>pd", function()
	--@type string
	local date = os.date("%Y-%m-%d")
	vim.api.nvim_put({ date }, "c", true, true)
end, { desc = "Insert current date" })
vim.keymap.set("n", "<space><space>mpd", function()
	local success = pcall(vim.cmd, "normal! f]l")
	if success then
		--@type string
		local date = os.date("%Y-%m-%d")
		vim.api.nvim_put({ "(" .. date .. ") " }, "c", true, true)
		vim.cmd("normal! 0j")
	else
		print("Closing bracket ']' not found")
	end
end, { desc = "Insert current date in a Markdown to-do item" })

--- Language-specific Settings ---
vim.api.nvim_create_autocmd("FileType", {
	pattern = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
	callback = function()
		vim.keymap.set(
			"n",
			"<space><space>og",
			"iconsole.log();<Esc>F)i",
			{ noremap = true, silent = true, desc = "console.log()" }
		)
		vim.keymap.set(
			"n",
			"<space><space>pog",
			"iconsole.log(': ', );<Esc>F:Pf,lp",
			{ noremap = true, silent = true, desc = "console.log() with label" }
		)
		vim.keymap.set(
			"v",
			"<space><space>og",
			"yoconsole.log(': ', );<Esc>F:Pf,lp",
			{ noremap = true, silent = true, desc = "console.log() from selection" }
		)
	end,
})
