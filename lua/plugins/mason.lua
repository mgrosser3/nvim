vim.pack.add({
	{ src = "https://github.com/williamboman/mason.nvim" },
})

local plugin = require("mason")

plugin.setup({
	ui = {
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
			border = "rounded",
		},
	},
})
