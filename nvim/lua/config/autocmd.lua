-- Assembly filetype detection
vim.filetype.add({
	extension = {
		nasm = "asm", -- NASM source
		s = "asm", -- GNU Assembly source
		S = "asm", -- Preprocessed GNU Assembly
	},
})

-- Keep the terminal background visible (true transparency) for every
-- colorscheme, including when switching at runtime with :colorscheme.
-- Uses :highlight so the colorscheme's foreground colors are preserved.
vim.api.nvim_create_autocmd("ColorScheme", {
	callback = function()
		for _, group in ipairs({
			"Normal",
			"NormalNC",
			"NormalFloat",
			"SignColumn",
			"FoldColumn",
			"TabLineFill",
		}) do
			vim.cmd("highlight " .. group .. " guibg=NONE ctermbg=NONE")
		end
	end,
})
