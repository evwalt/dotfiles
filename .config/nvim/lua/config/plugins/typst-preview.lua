return {
	"chomosuke/typst-preview.nvim",
	ft = "typst",
	version = "1.*",
	keys = {
		{ "<space>o", "<cmd>TypstPreview<cr>", ft = "typst", desc = "Open Typst preview" },
	},
	opts = {
		invert_colors = "auto",
	}, -- lazy.nvim will implicitly calls `setup {}`
}
