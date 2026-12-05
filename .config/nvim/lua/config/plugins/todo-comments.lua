return {
	"folke/todo-comments.nvim",
	-- enabled = false,
	event = { "BufReadPost", "BufNewFile" },
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		highlight = {
			comments_only = true, -- uses treesitter to match keywords in comments only
			keyword = "bg",
			pattern = [[.*<(KEYWORDS)\s*]], -- pattern or table of patterns, used for highlighting (vim regex)
		},
		search = {
			pattern = [[\b(KEYWORDS)\b]], -- match without the extra colon. You'll likely get false positives
		},
		keywords = {
			PROJECT = { icon = "󰴊", color = "hint", alt = { "SUBPROJECT" } },
		},
	},
	config = function(_, opts)
		require("todo-comments").setup(opts)

		-- todo-comments keeps `comments_only` as a global option, so update it when
		-- the active buffer's filetype changes. Markdown has no general-purpose
		-- comment node for ordinary headings, list items, or paragraphs.
		local config = require("todo-comments.config")
		local highlight = require("todo-comments.highlight")
		local group = vim.api.nvim_create_augroup("todo-comments-filetype", { clear = true })

		local function refresh(buf)
			if not vim.api.nvim_buf_is_valid(buf) then
				return
			end
			if not config.options.highlight then
				vim.defer_fn(function()
					refresh(buf)
				end, 0)
				return
			end
			config.options.highlight.comments_only = vim.bo[buf].filetype ~= "markdown"
			highlight.invalidate(buf, 0, -1)
		end

		vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
			group = group,
			callback = function(args)
				refresh(args.buf)
			end,
		})

		vim.defer_fn(function()
			refresh(vim.api.nvim_get_current_buf())
		end, 0)
	end,
}
