return {
	"goolord/alpha-nvim",

	dependencies = {
		"nvim-mini/mini.icons",
	},

	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		-- ========================================================
		-- HEADER
		-- ========================================================

		local header_path = vim.fn.stdpath("config") .. "/lua/plugins/nvim_header.txt"

		dashboard.section.header.val = vim.fn.readfile(header_path)

		dashboard.section.header.opts = {
			position = "left",
			hl = "AlphaHeader",
		}

		-- ========================================================
		-- FOOTER
		-- ========================================================

		dashboard.section.footer.val = {
			'"- Understand everything. Assume nothing."',
		}

		dashboard.section.footer.opts = {
			position = "center",
			hl = "Comment",
		}

		-- ========================================================
		-- BUTTONS
		-- ========================================================

		dashboard.section.buttons.val = {}

		-- ========================================================
		-- LAYOUT
		-- ========================================================

		dashboard.config.layout = {
			{ type = "padding", val = 2 },
			dashboard.section.header,
			{ type = "padding", val = 2 },
			dashboard.section.buttons,
		}

        -- Remove Alpha's default 5-character horizontal margin.
        dashboard.config.opts.margin = 0

		alpha.setup(dashboard.config)
	end,
}
