require("config.options")
require("config.keybinds")
require("config.autocmds")
require("plugins")
vim.lsp.enable("jdtls", false)
vim.api.nvim_create_autocmd("FileType", {
	pattern = "java",
	callback = function(args)
		require("lsp.jdtls_setup").setup()
	end,
})

