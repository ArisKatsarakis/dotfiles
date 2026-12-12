return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters = {
				["markdown-toc"] = {
					condition = function(_, ctx)
						for _, line in ipairs(vim.api.nvim_buf_get_lines(ctx.buf, 0, -1, false)) do
							if line:find("<!%-%- toc %-%->") then
								return true
							end
						end
					end,
				},
				["markdownlint-cli2"] = {
					condition = function(_, ctx)
						local diag = vim.tbl_filter(function(d)
							return d.source == "markdownlint"
						end, vim.diagnostic.get(ctx.buf))
						return #diag > 0
					end,
				},
			},
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				lua = { "stylua" },
				java = { "google-java-format" },
				php = { "pint" },
				blade = { "blade-formatter" },
				-- .h files open as cpp, so map both; clang-format reads the project's .clang-format
				c = { "clang-format" },
				cpp = { "clang-format" },
				-- goimports = gofmt + adds/removes imports
				go = { "goimports" },
			},
			format_on_save = function(bufnr)
				local ft = vim.bo[bufnr].filetype
				if ft == "go" then
					return { timeout_ms = 3000, lsp_fallback = false }
				end
				if ft == "php" or ft == "blade" then
					return { timeout_ms = 5000, lsp_fallback = false }
				end
				if ft == "c" or ft == "cpp" then
					return { timeout_ms = 5000, lsp_fallback = false }
				end
			end,
		})

		conform.formatters["pint"] = {
			command = function()
				local local_bin = vim.fn.getcwd() .. "/vendor/bin/pint"
				return vim.fn.executable(local_bin) == 1 and local_bin or "pint"
			end,
			timeout_ms = 1999999,
			args = function(_, ctx)
				local config_path = vim.fn.getcwd() .. "/pint.json"
				if vim.fn.filereadable(config_path) == 1 then
					return { "--no-interaction", "--config", config_path, "$FILENAME" }
				end
				return { "--no-interaction", "--preset", "psr12", "$FILENAME" }
			end,
			stdin = false,
		}

		-- java formatter
		conform.formatters["google-java-format"] = {
			prepend_args = { "--aosp" }, -- Use 4 spaces (Android style)
		}

		-- Configure individual formatters
		conform.formatters.prettier = {
			args = {
				"--stdin-filepath",
				"$FILENAME",
				"--tab-width",
				"2",
				"--use-tabs",
				"false",
			},
		}
		conform.formatters.shfmt = {
			prepend_args = { "-i", "4" },
		}

		vim.keymap.set({ "n", "v" }, "<leader>mp", function()
			conform.format({
				lsp_fallback = true,
				async = false,
				timeout_ms = 1999999,
			})
		end, { desc = "Format whole file or range (in visual mode) with" })
	end,
}
