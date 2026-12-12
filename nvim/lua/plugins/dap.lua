return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
	},
	keys = {
		{ "<leader>pd", function() require("dap").continue() end, desc = "Debug: Start" },
		{ "<leader>bpr", function() require("dap").continue() end, desc = "Debug: Continue" },
		{ "<S-F5>", function() require("dap").terminate() end, desc = "Debug: Stop" },
		{ "<leader>bpt", function() require("dap").toggle_breakpoint() end, desc = "Debug: Toggle breakpoint" },
		{ "<F11>", function() require("dap").step_into() end, desc = "Debug: Step into" },
		{ "<S-F11>", function() require("dap").step_out() end, desc = "Debug: Step out" },
		{
			"<leader>B",
			function()
				require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end,
			desc = "Debug: Conditional breakpoint",
		},
		{ "<leader>U", function() require("dapui").toggle() end, desc = "Debug: Toggle UI" },
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")

		dapui.setup()

		-- Open the UI when a session starts, close it when the session ends
		dap.listeners.before.attach.dapui_config = dapui.open
		dap.listeners.before.launch.dapui_config = dapui.open
		dap.listeners.before.event_terminated.dapui_config = dapui.close
		dap.listeners.before.event_exited.dapui_config = dapui.close

		-- `s` steps over only while debugging; outside a session it keeps its usual mapping (Flash jump)
		local saved_s_mapping = nil
		dap.listeners.after.event_initialized.step_over_key = function()
			if saved_s_mapping then
				return
			end
			saved_s_mapping = vim.fn.maparg("s", "n", false, true)
			vim.keymap.set("n", "s", dap.step_over, { desc = "Debug: Step over" })
		end
		local function restore_s_mapping()
			if not saved_s_mapping then
				return
			end
			vim.keymap.del("n", "s")
			if not vim.tbl_isempty(saved_s_mapping) then
				vim.fn.mapset(saved_s_mapping)
			end
			saved_s_mapping = nil
		end
		dap.listeners.before.event_terminated.step_over_key = restore_s_mapping
		dap.listeners.before.event_exited.step_over_key = restore_s_mapping
		dap.listeners.before.disconnect.step_over_key = restore_s_mapping

		-- Remote attach to the Tomcat container's JDWP port (see project Dockerfile).
		-- Appended rather than assigned so nvim-jdtls' main-class configs are kept.
		dap.configurations.java = dap.configurations.java or {}
		table.insert(dap.configurations.java, {
			type = "java",
			request = "attach",
			name = "Attach Tomcat (Docker)",
			hostName = "127.0.0.1",
			port = 5005,
		})

		vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
		vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
		vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })
	end,
}
