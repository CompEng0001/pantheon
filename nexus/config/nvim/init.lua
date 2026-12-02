vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("plugins") -- settings for Vimscript plugins
require("plugin_manager") -- bootstrap lazy.nvim and load local plugins
require("colorscheme")
require("lsp")
require("diagnostics")
require("netrw")
require("statusline")
require("find")
require("grep")
require("autocommands")
require("formatting")
require("keymaps")
