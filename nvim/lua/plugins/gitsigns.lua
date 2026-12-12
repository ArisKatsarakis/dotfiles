local function diffview_toggle(cmd)
	if require("diffview.lib").get_current_view() then
		vim.cmd("DiffviewClose")
	else
		vim.cmd(cmd)
	end
end
return {
	{
		"lewis6991/gitsigns.nvim",
		opts = {
			on_attach = function(buf)
				local gs = require("gitsigns")
				local map = function(l, r)
					vim.keymap.set("n", l, r, { buffer = buf })
				end
				map("]h", function()
					gs.nav_hunk("next")
				end)
				map("[h", function()
					gs.nav_hunk("prev")
				end)
				map("<leader>hp", gs.preview_hunk)
				map("<leader>hs", gs.stage_hunk)
				map("<leader>hr", gs.reset_hunk)
				map("<leader>hb", gs.blame_line)
			end,
		},
	},
	{
		"dlyongemallo/diffview-plus.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory" },
		keys = {
			{
				"<leader>gd",
				function()
					diffview_toggle("DiffviewOpen")
				end,
				desc = "Toggle review changes",
			},
			{
				"<leader>gh",
				function()
					diffview_toggle("DiffviewFileHistory %")
				end,
				desc = "Toggle file history",
			},
		},
	},
}
