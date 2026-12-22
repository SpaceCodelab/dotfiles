return {
	-- {
	-- 	"water-sucks/darkrose.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("darkrose").setup({
	-- 			styles = { bold = true, italic = true, underline = true },
	-- 		})
	-- 	end,
	-- },
	-- {
	-- 	"harshrajsachan/omni.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	--
	-- 	config = function()
	-- 		vim.cmd("colorscheme darkrose")
	-- 	end,
	-- },
	{
		"rose-pine/neovim",
		name = "rose-pine",
		priority = 1000, -- Load before other plugins
		config = function()
			vim.cmd("colorscheme rose-pine")
		end,
	},
}
