-- plugins
vim.pack.add({
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/b0o/SchemaStore.nvim",
})

-- setup
require("mason").setup()
require("mason-lspconfig").setup({})

require("mason-tool-installer").setup({
	ensure_installed = {
		"stylua",
		"prettierd",
		"eslint",
		"lua_ls",
		"tailwindcss-language-server",
		"ts_ls",
		"jsonls",
		"yamlls",
		"biome",
	},
	auto_update = false,
	run_on_start = true,
})

-- diagnostics
vim.diagnostic.config({
	severity_sort = true,
	float = { border = "rounded", source = "if_many" },
	virtual_text = { source = "if_many", spacing = 2 },
})

-- keymaps (on LSP attach)
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("nvim-lsp-attach", { clear = true }),
	callback = function(event)
		local map = function(keys, func, desc, mode)
			mode = mode or "n"
			vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
		end

		map("<leader>vcr", vim.lsp.buf.rename, "[R]e[n]ame")
		map("<leader>vca", vim.lsp.buf.code_action, "[G]oto Code [A]ction", { "n", "x" })
		map("<leader>vgr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")
		map("<leader>vgi", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")
		map("<leader>gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")
		map("<leader>vgd", vim.lsp.buf.declaration, "[G]oto [D]eclaration")
		map("<leader>vbs", require("telescope.builtin").lsp_document_symbols, "Open Document Symbols")
		map("<leader>vws", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Open Workspace Symbols")
		map("<leader>vgt", require("telescope.builtin").lsp_type_definitions, "[G]oto [T]ype Definition")

		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
			local hl_group = vim.api.nvim_create_augroup("nvim-lsp-highlight", { clear = false })
			vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
				buffer = event.buf,
				group = hl_group,
				callback = vim.lsp.buf.document_highlight,
			})
			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
				buffer = event.buf,
				group = hl_group,
				callback = vim.lsp.buf.clear_references,
			})
			vim.api.nvim_create_autocmd("LspDetach", {
				group = vim.api.nvim_create_augroup("nvim-lsp-detach", { clear = true }),
				callback = function(event2)
					vim.lsp.buf.clear_references()
					vim.api.nvim_clear_autocmds({ group = "nvim-lsp-highlight", buffer = event2.buf })
				end,
			})
		end

		if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
			map("<leader>th", function()
				vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
			end, "[T]oggle Inlay [H]ints")
		end
	end,
})

-- per-server config
vim.lsp.config("lua_ls", {
	settings = {
		Lua = { completion = { callSnippet = "Replace" } },
	},
})

vim.lsp.config("jsonls", {
	settings = {
		json = { schemas = require("schemastore").json.schemas(), validate = { enable = true } },
	},
})

vim.lsp.config("yamlls", {
	settings = {
		yaml = { schemaStore = { enable = false, url = "" }, schemas = require("schemastore").yaml.schemas() },
	},
})
