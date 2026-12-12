-- The plugin's own terminal-mode mappings use Vim's "<C-w>:" syntax. Neovim
-- sends those keys to the program in the terminal instead, so pressing <C-h>
-- in the Claude Code terminal typed "TmuxNavigateLeft" + Enter into its
-- prompt. Its mappings are turned off and these work in normal and terminal mode.

-- navigate returns an expr mapping: fzf terminals keep the key, everything
-- else runs the navigator command without leaving terminal mode.
local function navigate(command, key)
	return function()
		if vim.bo.filetype == "fzf" then
			return key
		end
		return "<Cmd>" .. command .. "<CR>"
	end
end

return {
	"christoomey/vim-tmux-navigator",
	init = function()
		vim.g.tmux_navigator_no_mappings = 1
	end,
	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
	},
	keys = {
		{ "<c-h>", navigate("TmuxNavigateLeft", "<c-h>"), mode = { "n", "t" }, expr = true, desc = "Window left" },
		{ "<c-j>", navigate("TmuxNavigateDown", "<c-j>"), mode = { "n", "t" }, expr = true, desc = "Window down" },
		{ "<c-k>", navigate("TmuxNavigateUp", "<c-k>"), mode = { "n", "t" }, expr = true, desc = "Window up" },
		{ "<c-l>", navigate("TmuxNavigateRight", "<c-l>"), mode = { "n", "t" }, expr = true, desc = "Window right" },
		-- Normal mode only: in terminal mode <C-\> starts <C-\><C-n>.
		{ "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>", desc = "Previous window" },
	},
}
