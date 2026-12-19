vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
})

vim.pack.add({
	{ src = "https://github.com/rebelot/kanagawa.nvim", name = "kanagawa" },
})

vim.pack.add({
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
})

vim.pack.add({
	{ src = "https://github.com/sainnhe/everforest", name = "everforest" },
})

require("rose-pine").setup()
vim.cmd("colorscheme rose-pine")
