return {
	{
		"tjdevries/express_line.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},

		config = function()
			local el = require("el")
			local extensions = require("el.extensions")
			local subscribe = require("el.subscribe")

			local generator = function(_window, _buffer)
				local segments = {}

				-- Left: mode
				table.insert(segments, " ")
				table.insert(segments, extensions.mode)
				table.insert(segments, "  ")

				-- Filename and buffer state
				table.insert(segments, "%f")
				table.insert(segments, "%m")
				table.insert(segments, "%r")

				-- Git branch
				table.insert(
					segments,
					subscribe.buf_autocmd("el_git_branch", "BufEnter", function(window, buffer)
						local branch = extensions.git_branch(window, buffer)

						if branch then
							return "  git:" .. branch
						end
					end)
				)

				-- Git changes
				table.insert(
					segments,
					subscribe.buf_autocmd("el_git_status", "BufWritePost", function(window, buffer)
						local changes = extensions.git_changes(window, buffer)

						if changes then
							return "  " .. changes
						end
					end)
				)

				-- Right side
				table.insert(segments, "%=")

				-- File information
				table.insert(segments, "%{&filetype}")
				table.insert(segments, "  ")

				-- Encoding and file format
				table.insert(segments, "%{&fileencoding !=# '' ? &fileencoding : &encoding}")
				table.insert(segments, "  ")
				table.insert(segments, "%{&fileformat}")
				table.insert(segments, "  ")

				-- Cursor position
				table.insert(segments, "%l:%c")
				table.insert(segments, "  ")
				table.insert(segments, "%p%%")
				table.insert(segments, " ")

				return segments
			end

			el.setup({
				generator = generator,
			})
		end,
	},
}
