return {
	"chomosuke/typst-preview.nvim",
	ft = "typst",
	version = "1.*",
	keys = {
		{ "<space>o", "<cmd>TypstPreviewToggle<cr>", ft = "typst", desc = "Toggle Typst preview" },
	},
	opts = {
		invert_colors = "auto",
	}, -- lazy.nvim will implicitly calls `setup {}`
}
