return {
	"kndndrj/nvim-dbee",
	dependencies = {
		"MunifTanjim/nui.nvim",
	},
	build = function()
		-- Install tries to automatically detect the install method.
		-- if it fails, try calling it with one of these parameters:
		--    "curl", "wget", "bitsadmin", "go"
		require("dbee").install()
	end,
	config = function()
		require("dbee").setup({
			sources = {
				require("dbee.sources").MemorySource:new({
					{
						id = "wild-think-web-app-mariadb",
						name = "wild-think-web-app-mariadb",
						type = "mysql",
						url = "mariadb://sail:password@tcp(localhost:3306)/wild_think_web_app",
					},
				}),
			},
		})
	end,
}
