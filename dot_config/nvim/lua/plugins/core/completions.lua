local profile = require("core.profile")

local sql_filetypes = { "sql", "mysql", "plsql" }

local per_filetype = {}
local providers = {
	-- Show buffer words alongside LSP items, not only when the server returns nothing.
	lsp = { fallbacks = {} },
}
if profile.enabled("dadbod") then
	for _, ft in ipairs(sql_filetypes) do
		per_filetype[ft] = { inherit_defaults = true, "dadbod" }
	end
	providers.dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" }
end

return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = { "rafamadriz/friendly-snippets" },
		opts = {
			keymap = {
				preset = "none",
				["<CR>"] = { "accept", "fallback" },
				["<C-Space>"] = { "show" },
				["<C-e>"] = { "cancel", "fallback" },
				["<C-b>"] = { "scroll_documentation_up", "fallback" },
				["<C-f>"] = { "scroll_documentation_down", "fallback" },
				["<C-n>"] = { "select_next", "fallback" },
				["<C-p>"] = { "select_prev", "fallback" },
			},
			completion = {
				list = { selection = { preselect = true, auto_insert = false } },
				menu = { border = "rounded" },
				documentation = { auto_show = true, window = { border = "rounded" } },
			},
			snippets = { preset = "default" },
			cmdline = { enabled = false },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				per_filetype = per_filetype,
				providers = providers,
			},
		},
	},
}
