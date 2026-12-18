-- Treesitter: syntax parsing, highlighting and textobjects
return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		branch = "main",

		config = function()
			-- Replaces `ensure_installed`
			require("nvim-treesitter").install({
				"c",
				"cpp",
				"lua",
				"vim",
				"vimdoc",
				"query",
				"bash",
				"python",
				"rust",
				"go",
				"javascript",
				"typescript",
				"tsx",
				"html",
				"css",
				"json",
				"markdown",
				"markdown_inline",
				"gitignore",
				"odin",
				"asm",
			})

			-- Replaces `highlight = { enable = true }` and `auto_install = true`
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					local lang = vim.treesitter.language.get_lang(args.match)
					if not lang then
						return
					end

					if not pcall(vim.treesitter.start, args.buf, lang) then
						pcall(function()
							require("nvim-treesitter").install({ lang })
						end)
					end
				end,
			})
		end,
	},

	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		lazy = false,
		branch = "main",
		dependencies = { "nvim-treesitter/nvim-treesitter" },

		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = {
					lookahead = true,
				},
			})

			-- Replaces `keymaps` inside `setup`
			local select = require("nvim-treesitter-textobjects.select")

			vim.keymap.set({ "x", "o" }, "af", function()
				select.select_textobject("@function.outer", "textobjects")
			end)

			vim.keymap.set({ "x", "o" }, "if", function()
				select.select_textobject("@function.inner", "textobjects")
			end)
		end,
	},
}
