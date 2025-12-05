return {
	{
		"mason-org/mason.nvim",
		opts = {}
	},
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"bashls",
				"clangd",
				"lua_ls",
				"gopls",
			}
		},
		dependencies = {
			{ "mason-org/mason.nvim", opts = {} },
			"neovim/nvim-lspconfig",
		},
		config = function()

            -- TODO: LspAttach autocommand or on_attach function has to be defined for propper use
            -- use of an lsp, like vim.lsp.buf.implementation doesn't work yet
			require("mason-lspconfig").setup {}
            vim.keymap.set("n", "<leader>k", vim.lsp.buf.hover, { desc = "Documentation"})

            vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "[R]e[n]ame" })
            vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "[C]ode [A]ction" })
            vim.keymap.set("n", "<leader>rf", vim.lsp.buf.references, { desc = "[R]e[f]erences" })
            vim.keymap.set("n", "<leader>td", vim.lsp.buf.type_definition, { desc = "[T]ype [D]efinition" })
            vim.keymap.set("n", "<leader>ds", vim.lsp.buf.document_symbol, { desc = "[D]ocument [S]ymbol" })
            vim.keymap.set("n", "<leader>im", vim.lsp.buf.implementation, { desc = "[I][M]plementation" })
            vim.keymap.set("i", "<C-s>", vim.lsp.buf.signature_help, { desc = "[S]ignature help" })
		end

	},
}
