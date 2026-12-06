-- Loose markdownlint mode: drops the blank-line and bold-label rules (see
-- ~/.config/markdownlint/loose.markdownlint.yaml) without a disable comment in
-- the file. On by default everywhere; <space><space>tl overrides it per buffer.
local M = {}

local DIR = os.getenv("HOME") .. "/.config/markdownlint/"

function M.enabled(bufnr)
	bufnr = (bufnr == nil or bufnr == 0) and vim.api.nvim_get_current_buf() or bufnr
	return vim.b[bufnr].md_loose ~= false
end

function M.config(bufnr)
	return DIR .. (M.enabled(bufnr) and "loose" or "config") .. ".markdownlint.yaml"
end

function M.toggle()
	local bufnr = vim.api.nvim_get_current_buf()
	if vim.bo[bufnr].filetype ~= "markdown" then
		vim.notify("Markdown loose: only for markdown buffers", vim.log.levels.WARN)
		return
	end
	vim.b[bufnr].md_loose = not M.enabled(bufnr)
	pcall(function()
		require("lint").try_lint()
	end)
	pcall(function()
		require("lualine").refresh()
	end)
	vim.notify("Markdown lint: " .. (M.enabled(bufnr) and "loose" or "strict") .. " for this buffer")
end

return M
