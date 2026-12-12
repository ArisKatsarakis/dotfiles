return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	---@type snacks.Config
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		--
		animate = {
			easing = "linear",
			fps = 120,
		},
		bigfile = { enabled = true },
		dashboard = { enabled = true },
		explorer = { enabled = true },
		indent = { enabled = true },
		input = { enabled = true },
		picker = { enabled = true },
		notifier = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = true },
		words = { enabled = true },
		scratch = {},
		gitbrowse = {},
		toggle = {},
	},
	keys = {
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "LazyGit",
		},
		{
			"<leader>gl",
			function()
				Snacks.lazygit.log()
			end,
			desc = "LazyGit",
		},
		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Delete Buffer",
		},
		{ "<leader>bD", ":bd<CR>", desc = "Delete Buffer" },
		{
			"<leader><space>",
			function()
				Snacks.picker.smart()
			end,
			desc = "Smart Find Files",
		},
		{
			"<leader>fh",
			function()
				Snacks.picker.help()
			end,
			desc = "Smart Find Files",
		},
		{
			"gi",
			function()
				Snacks.picker.lsp_implementations()
			end,
			desc = "Goto Implementation",
		},
		{ "<leader>cc", "<Cmd>:close<CR>", desc = "close window" },
		{
			"<leader>bs",
			function()
				Snacks.scratch()
			end,
			desc = "Toggle Scratch Buffer",
		},
		{
			"<leader>bS",
			function()
				Snacks.scratch.select()
			end,
			desc = "Select Scratch Buffer",
		},
		{
			"<leader>e",
			function()
				Snacks.explorer.reveal()
			end,
		},
		{
			"<leader>gB",
			function()
				Snacks.gitbrowse()
			end,
			desc = "Git Browse",
			mode = { "n", "v" },
		},
		{
			"<leader>ud",
			function()
				Snacks.toggle.diagnostics():toggle()
			end,
			desc = "Toggle Diagnostics",
		},
		{
			"<leader>ul",
			function()
				Snacks.toggle.line_number():toggle()
			end,
			desc = "Toggle Line Numbers",
		},
		{
			"<leader>ui",
			function()
				Snacks.toggle.inlay_hints():toggle()
			end,
			desc = "Toggle Inlay Hints",
		},
		{
			"<leader>ut",
			function()
				Snacks.toggle.treesitter():toggle()
			end,
			desc = "Toggle Treesitter Highlight",
		},
		{
			"<leader>uw",
			function()
				Snacks.toggle.option("wrap"):toggle()
			end,
			desc = "Toggle Wrap",
		},
		{
			"<leader>us",
			function()
				Snacks.toggle.option("spell"):toggle()
			end,
			desc = "Toggle Spell",
		},
	},
}
