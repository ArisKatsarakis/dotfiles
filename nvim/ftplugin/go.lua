-- Go buffers

-- gofmt indents with tabs, so don't expand them in Go files
vim.opt_local.expandtab = false
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4

-- treesitter (main branch) only installs parsers; highlighting is started per buffer
pcall(vim.treesitter.start)

local test_cmd = { "go", "test", "-race", "-cover" }

-- Run a command in a terminal split at the bottom
local function run_in_split(cmd, cwd)
	vim.cmd("botright 15new")
	vim.fn.jobstart(cmd, { term = true, cwd = cwd })
end

local opts = { buffer = true, silent = true }

opts.desc = "Go: test current package"
vim.keymap.set("n", "<leader>ct", function()
	run_in_split(vim.list_extend(vim.deepcopy(test_cmd), { "." }), vim.fn.expand("%:p:h"))
end, opts)

opts.desc = "Go: test whole module"
vim.keymap.set("n", "<leader>cT", function()
	local root = vim.fs.root(0, "go.mod")
	if not root then
		vim.notify("No go.mod found above this file", vim.log.levels.WARN)
		return
	end
	run_in_split(vim.list_extend(vim.deepcopy(test_cmd), { "./..." }), root)
end, opts)
