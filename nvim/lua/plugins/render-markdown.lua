local palette = require("palette")

-- Reverse-video heading bars, one color per level (H1..H6).
local heading_colors = {
	palette.error, -- H1
	palette.warning, -- H2
	"#c4b28a", -- H3 (dragonYellow, softer than palette.default)
	palette.test, -- H4
	palette.info, -- H5
	palette.safety, -- H6
}

return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown", "md" },
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
	opts = {
		file_types = { "markdown", "md", "codecompanion" },
		render_modes = { "n", "no", "c", "t", "i", "ic" },
		heading = {
			sign = false,
			width = "block",
			left_pad = 1,
			right_pad = 0,
			position = "right",
			icons = function(ctx)
				return (""):rep(ctx.level) .. ""
			end,
		},
		code = {
			sign = false,
			border = "thin",
			width = "block",
			above = "▁",
			below = "▔",
			language_left = "",
			language_right = " ",
			language_border = "─",
			left_pad = 1,
			right_pad = 1,
			inline = true,
			inline_pad = 2,
		},
		checkbox = { enabled = true },
	},
	config = function(_, opts)
		require("render-markdown").setup(opts)

		-- Replace render-markdown's default heading groups with reverse-video
		-- variants built from our palette, so the background fills the heading
		-- block with a solid color and the text sits in the Normal bg color.
		local function setup_heading_hl_groups()
			for level, color in ipairs(heading_colors) do
				local spec = { fg = color, bold = true }
				vim.api.nvim_set_hl(0, "RenderMarkdownH" .. level, spec)
				vim.api.nvim_set_hl(
					0,
					"RenderMarkdownH" .. level .. "Bg",
					vim.tbl_extend("force", spec, { reverse = true })
				)
			end
		end
		-- Minimal code blocks: no bg, dim rules, dim language label.
		vim.api.nvim_set_hl(0, "RenderMarkdownCode", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "RenderMarkdownCodeBorder", { fg = "#393836", bg = "NONE" })
		vim.api.nvim_set_hl(0, "RenderMarkdownCodeInfo", { fg = "#625e5a", bg = "NONE" })
		vim.api.nvim_set_hl(0, "RenderMarkdownCodeInline", { fg = palette.hint, bg = "NONE" })

		setup_heading_hl_groups()

		vim.api.nvim_create_autocmd("Colorscheme", {
			group = vim.api.nvim_create_augroup("RenderMarkdownHeadingHl", { clear = true }),
			desc = "Reapply render-markdown heading highlights after a colorscheme change",
			callback = setup_heading_hl_groups,
		})
	end,
}
