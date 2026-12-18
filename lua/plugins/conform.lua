vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
})

local conform = require("conform")

conform.setup({

	formatters_by_ft = {
		lua = { "stylua" },
		python = { "isort", "black" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier_markdown" },
		haskell = { "ormolu" },
	},

	formatters = {
		prettier_markdown = {
			command = "prettier",
			args = {
				"--prose-wrap",
				"always",
				"--print-width",
				"80",
				"--stdin-filepath",
				"$FILENAME",
			},
		},
	},

	format_on_save = {
		-- I recommend these options. See :help conform.format for details.
		lsp_fallback = true,
		timeout_ms = 500,
	},
})
