-- Treesitter: syntax parsing, highlighting and textobjects
return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		branch = "main",

		config = function()
			local parsers = {
				-- Systems programming
				"c",
				"cpp",
				"rust",
				"go",
				"odin",
				"asm",

				-- Scripting
				"lua",
				"vim",
				"vimdoc",
				"bash",
				"python",

				-- Web development
				"javascript",
				"typescript",
				"tsx",
				"html",
				"css",

				-- Data and configuration
				"json",
				"sql",

				-- Documentation
				"markdown",
				"markdown_inline",
				"gitignore",
				"query",
			}

			-- Install only explicitly selected parsers
			require("nvim-treesitter").install(parsers)

			-- Parser allowlist
			local allowed = {}
			for _, parser in ipairs(parsers) do
				allowed[parser] = true
			end

			-- Enable highlighting only for allowed parsers
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					local lang = vim.treesitter.language.get_lang(args.match)

					if not lang or not allowed[lang] then
						return
					end

					pcall(vim.treesitter.start, args.buf, lang)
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
