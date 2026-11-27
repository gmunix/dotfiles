return {
	{
		"echasnovski/mini.nvim",
		version = false,
		event = "VimEnter",
		config = function()
			local icons = require("mini.icons")
			icons.setup({ style = "glyph" })
			icons.mock_nvim_web_devicons()
			icons.tweak_lsp_kind()

			require("mini.pick").setup()
			require("mini.bufremove").setup()
			require("mini.pairs").setup()
			require("mini.surround").setup({
				mappings = {
					add = "ys",
					delete = "ds",
					find = "",
					find_left = "",
					highlight = "",
					replace = "cs",
					suffix_last = "",
					suffix_next = "",
				},
			})
			vim.keymap.set("x", "S", [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true })
			vim.keymap.set("n", "yss", "ys_", { remap = true, desc = "Surround line" })

		end,
		keys = {
			{ "<leader>ff", function() MiniPick.builtin.files() end, desc = "Find files" },
			{ "<leader>fg", function() MiniPick.builtin.grep_live() end, desc = "Live grep" },
			{ "<leader>fb", function() MiniPick.builtin.buffers() end, desc = "Open buffers" },
			{ "<leader>fF", function() require("core.picker").files_all() end, desc = "Find files (hidden + ignored)" },
			{ "<leader>fG", function() require("core.picker").grep_all() end, desc = "Live grep (hidden + ignored)" },
			{
				"<leader>bd",
				function()
					require("mini.bufremove").delete(0, false)
				end,
				desc = "Delete buffer",
			},
			{
				"<leader>bD",
				function()
					require("mini.bufremove").delete(0, true)
				end,
				desc = "Wipeout buffer",
			},
		},
	},
}
