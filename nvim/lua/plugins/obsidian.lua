return {
	"epwalsh/obsidian.nvim",
	version = "*",
	lazy = true,
	ft = "markdown",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	opts = {
		workspaces = {
			{
				name = "obsidian-git",
				path = "/Users/diaolos/github/obsidian/obsidian-git",
			},
		},
		completion = {
			nvim_cmp = true,
			min_chars = 2,
		},
		daily_notes = {
			folder = "Calendar",
			date_format = "%Y-%m-%d",
			template = nil,
		},
		templates = {
			folder = "Templates",
			date_format = "%Y-%m-%d",
			time_format = "%H:%M",
		},
		picker = {
			name = "telescope.nvim",
		},
		ui = {
			enable = true,
		},
		attachments = {
			img_folder = "Excalidraw",
		},
		mappings = {
			["gf"] = {
				action = function()
					return require("obsidian").util.gf_passthrough()
				end,
				opts = { noremap = false, expr = true, buffer = true },
			},
			["<leader>ch"] = {
				action = function()
					return require("obsidian").util.toggle_checkbox()
				end,
				opts = { buffer = true },
			},
			["<cr>"] = {
				action = function()
					return require("obsidian").util.smart_action()
				end,
				opts = { buffer = true, expr = true },
			},
		},
	},
}
