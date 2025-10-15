local lsp_capabilities = require("blink.cmp").get_lsp_capabilities()
return {
	cmd = { "tinymist" },
	filetypes = { "typst" },
	-- root_dir = require("lspconfig").util.root_pattern(".git"),
	single_file_support = true,
	capabilities = lsp_capabilities,
	on_attach = function(client, bufnr)
		vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
	end,
	settings = {
		formatterMode = "typstyle",
		exportPdf = "onType",
		sematicTokens = "disable",
	},
}
