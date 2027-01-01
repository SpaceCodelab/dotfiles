-- Leader keys must be set before any keymap is defined
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.keymaps")
require("config.autocmd")
require("config.plugMan")
