
vim.pack.add({
	"https://codeberg.org/mfussenegger/nvim-lint.git",
})
	local event = {
		"BufReadPre",
		"BufNewFile",
	}
  vim.api.nvim_create_autocmd(event, {
  callback = function()
		local lint = require("lint")
		lint.linters_by_ft = {
			javascript = { "eslint", "biomejs" },
			typescript = { "eslint", "biomejs" },
			javascriptreact = { "eslint" },
			typescriptreact = { "eslint" },
			svelte = { "eslint" },
			kotlin = { "ktlint" },
			terraform = { "tflint" },
			python = { "pylint" },
		}
		vim.keymap.set("n", "<leader>lr", function()
			vim.diagnostic.reset()
			vim.cmd("lsp restart")
		end, { desc = "clear lint" })

		vim.keymap.set("n", "<leader>lb", function()
			lint.try_lint()
		end, { desc = "Trigger linting with for current buffer" })

		vim.keymap.set("n", "<leader>ls", function()
			lint.try_lint("cspell")
		end, { desc = "Trigger linting with cspell for current file" })


  end,
})
