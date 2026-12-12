return {
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			vim.opt.termguicolors = true
			require("bufferline").setup({
				options = {
					diagnostics = "nvim_lsp",
					diagnostics_indicator = function(count, level)
						local icon = level:match("error") and " " or " "
						return icon .. count
					end,
					numbers = "ordinal",
					offsets = {
						{
							filetype = "snacks_picker_list",
							text = "Explorer",
							text_align = "center",
							separator = true,
						},
					},
				},
			})
			vim.keymap.set("n", "<leader>bl", ":BufferLineCloseRight<CR>", { desc = " Close all Buffers right" })
			vim.keymap.set("n", "<leader>bh", ":BufferLineCloseLeft<CR>", { desc = " Close all Buffers right" })
			vim.keymap.set("n", "<leader>bo", ":BufferLineCloseOthers<CR>", { desc = "Close all others Buffers" })
			for i = 1, 9 do
				vim.keymap.set(
					"n",
					"<leader>" .. i,
					":BufferLineGoToBuffer " .. i .. "<CR>",
					{ desc = "Go to buffer " .. i }
				)
			end
		end,
	},
}
