-- Settings for Vimscript plugins (installed by lazy.nvim).
-- Lua plugin setup lives in plugin_manager.lua.

-- indentLine.
vim.g.indentLine_char_list = { "|", "¦", "┆", "┊" }
vim.g.indentLine_setColors = 1
vim.g.indentLine_fileTypeExclude = { "help", "main", "netrw", "json" }

-- vim-better-whitespace.  This plugin provides :StripWhitespace.
vim.g.better_whitespace_filetypes_blacklist = {
	"diff",
	"gitcommit",
	"help",
	"markdown",
	"netrw",
}

vim.keymap.set("n", "<leader>sw", "<cmd>StripWhitespace<cr>", {
	silent = true,
	desc = "Strip trailing whitespace",
})

-- vim-signify.
-- updatetime is set to 100 in options.lua so signs refresh quickly.

-- Goyo + Limelight.

-- Explicit dimming colours for Tender.
vim.g.limelight_conceal_ctermfg = 240
vim.g.limelight_conceal_guifg = "#666666"

local writing_group = vim.api.nvim_create_augroup("writing_plugins", { clear = true })

vim.api.nvim_create_autocmd("User", {
	group = writing_group,
	pattern = "GoyoEnter",
	callback = function()
		pcall(vim.cmd, "Limelight")
	end,
})

vim.api.nvim_create_autocmd("User", {
	group = writing_group,
	pattern = "GoyoLeave",
	callback = function()
		pcall(vim.cmd, "Limelight!")
	end,
})

vim.api.nvim_create_autocmd("VimEnter", {
	group = writing_group,
	callback = function()
		pcall(vim.cmd, "Limelight")
	end,
})

-- vimtex.
vim.g.tex_flavor = "latex"

-- minimap-vim.
vim.g.minimap_auto_start = 1
vim.g.minimap_auto_start_win_enter = 1
