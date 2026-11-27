local M = {}

-- Shared ripgrep exclusions for generated artifacts, dependency directories, and caches.
local rg_globs = {
	-- VCS and JS/TS artifacts
	"!**/.git/**",
	"!**/node_modules/**",
	"!**/.next/**",
	"!**/.nuxt/**",
	"!**/.turbo/**",
	"!**/.vite/**",
	"!**/.yarn/**",
	"!**/.pnpm-store/**",
	"!**/.parcel-cache/**",
	"!**/.vercel/**",
	"!**/coverage/**",
	"!**/dist/**",
	"!**/build/**",
	-- Elixir
	"!**/_build/**",
	"!**/deps/**",
	"!**/.elixir_ls/**",
	-- Python
	"!**/__pycache__/**",
	"!**/.pytest_cache/**",
	"!**/.mypy_cache/**",
	"!**/.ruff_cache/**",
	"!**/.tox/**",
	"!**/.venv/**",
	"!**/venv/**",
	"!**/*.pyc",
	-- Java/JVM
	"!**/.gradle/**",
	"!**/target/**",
	"!**/out/**",
	"!**/*.class",
	-- Go and generic caches
	"!**/vendor/**",
	"!**/.cache/**",
	"!**/tmp/**",
}

local function with_search_ignores(args)
	local result = vim.deepcopy(args)
	for _, glob in ipairs(rg_globs) do
		vim.list_extend(result, { "--glob", glob })
	end
	return result
end

function M.files_all()
	MiniPick.builtin.cli({ command = with_search_ignores({ "rg", "--files", "--hidden", "--no-ignore" }) }, { source = { name = "Files (hidden + ignored)" } })
end

function M.grep_all()
	local process
	local match = function(_, _, query)
		if process then
			process:kill()
			process = nil
		end
		local tick = MiniPick.get_querytick()
		if #query == 0 then
			MiniPick.set_picker_items({}, { do_match = false, querytick = tick })
			return
		end
		local command = { "rg", "--column", "--line-number", "--no-heading", "--color=never", "--smart-case" }
		vim.list_extend(command, with_search_ignores({ "--hidden", "--no-ignore" }))
		vim.list_extend(command, { "--", table.concat(query), "." })
		process = MiniPick.set_picker_items_from_cli(command, { set_items_opts = { do_match = false, querytick = tick } })
	end
	MiniPick.start({ source = { name = "Live grep (hidden + ignored)", items = {}, match = match } })
end

return M
