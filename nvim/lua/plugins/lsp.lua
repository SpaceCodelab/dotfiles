return {
	----------------------------------------------------------------
	-- Completion: blink.cmp
	----------------------------------------------------------------
	{
		"saghen/blink.cmp",
		version = "*",

		dependencies = {
			"L3MON4D3/LuaSnip",
			"kristijanhusak/vim-dadbod-completion",
		},

		opts = {
			keymap = {
				preset = "default",

				["<C-p>"] = { "select_prev" },
				["<C-n>"] = { "select_next" },
				["<C-y>"] = { "select_and_accept" },
				["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
			},

			snippets = {
				preset = "luasnip",
			},

			sources = {
				default = {
					"lsp",
					"path",
					"snippets",
					"buffer",
				},

				per_filetype = {
					sql = { "dadbod", "snippets", "buffer" },
					mysql = { "dadbod", "snippets", "buffer" },
					plsql = { "dadbod", "snippets", "buffer" },
				},

				providers = {
					dadbod = {
						name = "Dadbod",
						module = "vim_dadbod_completion.blink",
						score_offset = 10,
					},
				},
			},

			completion = {
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 300,
					window = {
						border = "rounded",
					},
				},

				menu = {
					border = "rounded",
					draw = {
						columns = {
							{ "kind_icon" },
							{ "label", gap = 1 },
							{ "kind" },
						},
					},
				},
			},

			appearance = {
				nerd_font_variant = "mono",
			},
		},
	},

	----------------------------------------------------------------
	-- LSP
	----------------------------------------------------------------
	{
		"neovim/nvim-lspconfig",

		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
			"saghen/blink.cmp",
			"j-hui/fidget.nvim",
		},

		config = function()
			----------------------------------------------------------------
			-- Mason
			----------------------------------------------------------------

			require("mason").setup()

			require("mason-lspconfig").setup({
				ensure_installed = {
					"lua_ls",
					"rust_analyzer",
					"gopls",
					"vtsls",
					"tailwindcss",
					"basedpyright",
					"ruff",
					"clangd",
					"asm_lsp",
				},

				-- We explicitly enable servers below.
				automatic_enable = false,
			})

			----------------------------------------------------------------
			-- LSP capabilities
			----------------------------------------------------------------

			local capabilities = require("blink.cmp").get_lsp_capabilities()

			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			----------------------------------------------------------------
			-- C / C++
			----------------------------------------------------------------

			vim.lsp.config("clangd", {
				cmd = {
					"clangd",
					"--background-index",
				},

				init_options = {
					clangdFileStatus = true,

					fallbackFlags = {
						"-std=c++20",
						"-Wall",
					},
				},
			})

			----------------------------------------------------------------
			-- Assembly
			----------------------------------------------------------------

			vim.lsp.enable("asm_lsp")

			----------------------------------------------------------------
			-- Python
			----------------------------------------------------------------

			vim.lsp.config("basedpyright", {
				settings = {
					basedpyright = {
						analysis = {
							typeCheckingMode = "standard",
						},
					},
				},
			})

			vim.lsp.config("ruff", {
				settings = {
					ruff = {
						lineLength = 88,
					},
				},
			})

			----------------------------------------------------------------
			-- Lua
			----------------------------------------------------------------

			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
						},

						diagnostics = {
							globals = {
								"vim",
							},
						},

						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
							checkThirdParty = false,
						},

						-- Formatting handled by Conform + Stylua.
						format = {
							enable = false,
						},
					},
				},
			})

			----------------------------------------------------------------
			-- Rust / Go / TypeScript / Tailwind
			----------------------------------------------------------------

			vim.lsp.enable({
				"clangd",
				"lua_ls",
				"rust_analyzer",
				"gopls",
				"vtsls",
				"tailwindcss",
				"basedpyright",
				"ruff",
			})

			----------------------------------------------------------------
			-- Fidget
			----------------------------------------------------------------

			require("fidget").setup()

			----------------------------------------------------------------
			-- Diagnostics
			----------------------------------------------------------------

			vim.diagnostic.config({
				float = {
					focusable = false,
					style = "minimal",
					border = "rounded",
					source = "if_many",
					header = "",
					prefix = "",
				},
			})

			----------------------------------------------------------------
			-- LSP keymaps
			----------------------------------------------------------------

			local group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true })

			vim.api.nvim_create_autocmd("LspAttach", {
				group = group,

				callback = function(ev)
					local opts = {
						buffer = ev.buf,
						noremap = true,
						silent = true,
					}

					local map = function(key, action, desc)
						vim.keymap.set("n", key, action, {
							buffer = ev.buf,
							desc = desc,
							silent = true,
						})
					end

					map("gd", vim.lsp.buf.definition, "Go to definition")
					map("gr", vim.lsp.buf.references, "Go to references")
					map("K", vim.lsp.buf.hover, "Hover documentation")
					map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action")
				end,
			})
		end,
	},

	----------------------------------------------------------------
	-- External formatters / tools
	----------------------------------------------------------------

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",

		dependencies = {
			"williamboman/mason.nvim",
		},

		opts = {
			ensure_installed = {
				"stylua",
				"prettier",
			},
		},
	},
}
