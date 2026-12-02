-- Locally managed plugins. Nix supplies only Neovim and external tools.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local result = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		error("Could not bootstrap lazy.nvim: " .. result)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	-- Editing.
	{ "Raimondi/delimitMate" },
	{ "tpope/vim-sleuth" },
	{ "ntpeters/vim-better-whitespace" },
	{ "godlygeek/tabular" },

	-- UI / navigation.
	{ "Yggdroot/indentLine" },
	{ "wfxr/minimap.vim" },
	{ "RRethy/vim-illuminate" },

	-- Git.
	{ "mhinz/vim-signify" },

	-- Writing.
	{ "junegunn/goyo.vim" },
	{ "junegunn/limelight.vim" },
	{ "lervag/vimtex" },

	-- Filetypes formerly supplied by Nix packages.
	{ "mboughaba/i3config.vim" },
	-- swayconfig syntax is provided by newer Neovim runtimes; no separate
	-- sway plugin is necessary on those versions.

	-- Tree-sitter parsers. The legacy branch supports Neovim 0.11 and
	-- still provides nvim-treesitter.configs.
	-- Tree-sitter parser management for Neovim >= 0.12.
	-- The main branch replaces the legacy nvim-treesitter.configs API.
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
	},
	-- Markdown rendering inside the buffer.
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown" },
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			enabled = false,
			file_types = { "markdown" },
		},
	},

	-- HEX/RGBA and CSS function colour previews (replaces Hexokinase).
	{
		"catgoose/nvim-colorizer.lua",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			filetypes = { "*", "!help", "!terminal" },
			options = {
				parsers = { hex = { default = true }, rgb = { enable = true }, hsl = { enable = true } },
				display = { mode = "background" },
			},
		},
	},
}, {
	checker = { enabled = false },
	change_detection = { notify = false },
})
