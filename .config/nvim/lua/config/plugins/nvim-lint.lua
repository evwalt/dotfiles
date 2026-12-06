return {
	"mfussenegger/nvim-lint",
	-- enabled = false,
	event = { "BufReadPre", "BufWritePost" },
	opts = {},

	config = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			javascript = { "eslint" },
			javascriptreact = { "eslint" },
			markdown = { "markdownlint-cli2" },
			python = { "ruff" },
			svelte = { "eslint" },
			typescript = { "eslint" },
			typescriptreact = { "eslint" },
		}

		local markdownlint_cli2 = lint.linters["markdownlint-cli2"]
		markdownlint_cli2.cmd = "markdownlint-cli2"
		-- loose or strict config per buffer (config.md-loose)
		markdownlint_cli2.args = {
			"--config",
			function()
				return require("config.md-loose").config(0)
			end,
			"--",
		}

		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost" }, {
			group = lint_augroup,
			callback = function()
				lint.try_lint()
			end,
		})
	end,
}
