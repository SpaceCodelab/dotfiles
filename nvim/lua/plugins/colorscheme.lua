return {
	{
		"water-sucks/darkrose.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("darkrose").setup({
				styles = { bold = true, italic = true, underline = true },
			})
		end,
	},
	{
		"harshrajsachan/omni.nvim",
		lazy = false,
		priority = 1000,

		config = function()
			vim.cmd("colorscheme omni-ocean")
		end,
	},
}
