local HOME = os.getenv("HOME")
return {
	"stevearc/conform.nvim",
	-- enabled = false,
	cmd = "ConformInfo",
	keys = { "<space>v", "<space>m" },
	opts = {},

	config = function()
		local conform = require("conform")
		local util = require("conform.util")
		conform.setup({
			formatters_by_ft = {
				css = { "prettier" },
				liquid = { "prettier" },
				lua = { "stylua" },
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				html = { "prettier" },
				markdown = { "markdownlint-cli2" },
				prisma = { "prisma_fmt" },
				python = { "black" },
				toml = { "taplo" },
				scss = { "prettier" },
				sql = { "sqlfluff" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				vhdl = { "vsg" },
			},
			formatters = {
				black = {
					command = "black",
				},
				["markdownlint-cli2"] = {
					command = "markdownlint-cli2",
					-- prepend_args = { "--fix", "--config", HOME .. "/.config/markdownlint/config.markdownlint.yaml", "$FILENAME" },
					-- loose or strict config per buffer (config.md-loose)
					prepend_args = function(_, ctx)
						return { "--debug", "--fix", "--config", require("config.md-loose").config(ctx.buf), "%" }
					end,
				},
				prettier = {
					command = "prettier",
					args = {
						"--config",
						HOME .. "/.config/prettier/.prettierrc.toml",
						"--stdin-filepath",
						"$FILENAME",
					},
					stdin = true,
				},
				prisma_fmt = {
					command = "npx",
					args = { "prisma", "format", "--schema", "$FILENAME" },
					stdin = false,
				},
				sqlfluff = {
					command = "sqlfluff",
					args = { "fix", "--dialect", "ansi", "$FILENAME" },
					stdin = false,
				},
				-- ["taplo"] = {
				-- 	command = "taplo",
				-- 	prepend_args = { "fmt", "--option", "align_entries=true", "$FILENAME" },
				-- },
				vsg = {
					command = "vsg",
					args = { "-f", "$FILENAME", "--fix" },
					stdin = false,
				},
			},
		})

		--- Helper Functions ---
		local function shell_escape(path)
			return path:gsub(" ", "\\ "):gsub("%(", "\\("):gsub("%)", "\\)")
		end
		local function handle_view_and_format()
			local view = vim.fn.winsaveview()
			local filepath = vim.fn.expand("%:p")
			local safe_filepath = shell_escape(filepath)
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 5000,
				bufnr = vim.fn.bufnr(), -- Ensure correct buffer formatting
				args = { safe_filepath },
			})
			vim.cmd("checktime")
			vim.fn.winrestview(view)
		end

		--- Keymaps ---
		vim.keymap.set("n", "<space>v", function()
			-- conform.format({
			-- 	lsp_fallback = true,
			-- 	async = false,
			-- 	timeout_ms = 1000,
			-- })
			handle_view_and_format()
		end)

		vim.keymap.set("n", "<space>m", function()
			handle_view_and_format()
			vim.cmd("w")
		end)
	end,
}
