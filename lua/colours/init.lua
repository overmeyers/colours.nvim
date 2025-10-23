local M = {}

---@class ColoursConfig
---@field transparent? boolean (default: false)
---@field palette? table override

M._config = {}

---@param base table
---@param override table
---@return table
local function merge_tables(base, override)
	local result = vim.deepcopy(base)
	for k, v in pairs(override) do
		if type(v) == "table" and type(result[k]) == "table" then
			result[k] = merge_tables(result[k], v)
		else
			result[k] = v
		end
	end
	return result
end

---@param opts? ColoursConfig
function M.setup(opts)
	M._config = vim.tbl_deep_extend("force", M._config, opts or {})
end

---@param opts? ColoursConfig
function M.load(opts)
	opts = vim.tbl_deep_extend("force", M._config, opts or {})

	local palette_module = require("colours.palette")
	local palette = palette_module.get()

	if opts.palette then
		palette = merge_tables(palette, opts.palette)
	end

	require("colours.highlights").set_highlights(palette, opts.transparent)

	vim.o.background = "dark"

	local term = palette.terminal
	if not term then
		vim.notify("colours.nvim: Terminal colours not found in palette", vim.log.levels.WARN)
		return
	end

	vim.g.terminal_color_0 = term.black
	vim.g.terminal_color_1 = term.red
	vim.g.terminal_color_2 = term.green
	vim.g.terminal_color_3 = term.yellow
	vim.g.terminal_color_4 = term.blue
	vim.g.terminal_color_5 = term.magenta
	vim.g.terminal_color_6 = term.cyan
	vim.g.terminal_color_7 = term.white
	vim.g.terminal_color_8 = term.bright_black
	vim.g.terminal_color_9 = term.bright_red
	vim.g.terminal_color_10 = term.bright_green
	vim.g.terminal_color_11 = term.bright_yellow
	vim.g.terminal_color_12 = term.bright_blue
	vim.g.terminal_color_13 = term.bright_magenta
	vim.g.terminal_color_14 = term.bright_cyan
	vim.g.terminal_color_15 = term.bright_white
end

return M
