return {
	{
		"neovim/nvim-lspconfig",
		config=function()
			vim.lsp.enable("clangd")
            vim.lsp.config("qmlls", {
                cmd = { "qmlls", "-E" },
                filetypes = { "qml" },
            })
            vim.lsp.enable("qmlls")
		end,
	},
}
