local M = {}

---@class Palette
---@field bg string
---@field bg_accent string
---@field bg_float string
---@field fg string
---@field fg_dark string
---@field fg_bright string
---@field comment string
---@field error string
---@field warning string
---@field success string
---@field info string
---@field hint string
---@field func string
---@field keyword string
---@field string string
---@field string_alt string
---@field constant string
---@field constant_alt string
---@field type string
---@field operator string
---@field special string
---@field visual string
---@field terminal table

---@type Palette
M.palette = {
	bg = "#1b1616",
	bg_accent = "#2c2b2b",
	bg_float = "#393a44",
	fg = "#dbdbdd",
	fg_dark = "#9999a0",
	fg_bright = "#fdfafc",

	comment = "#6a6b72",
	error = "#fa6976",
	warning = "#ff937a",
	success = "#94bf55",
	info = "#54a2cc",
	hint = "#66ccaa",

	func = "#c0abff",
	keyword = "#69caff",
	string = "#ffc66d",
	string_alt = "#ffdba1",
	constant = "#c0abff",
	constant_alt = "#e2d9ff",
	type = "#ffc66d",
	operator = "#9999a0",
	special = "#66ccaa",

	visual = "#393a44",

	terminal = {
		black = "#2c2b2b",
		red = "#fa6976",
		green = "#94bf55",
		yellow = "#ffc66d",
		blue = "#54a2cc",
		magenta = "#c0abff",
		cyan = "#66ccaa",
		white = "#dbdbdd",
		bright_black = "#4b4c55",
		bright_red = "#ff937a",
		bright_green = "#b3e667",
		bright_yellow = "#ffdba1",
		bright_blue = "#69caff",
		bright_magenta = "#e2d9ff",
		bright_cyan = "#7fffd4",
		bright_white = "#fdfafc",
	},
}

---@return Palette
function M.get()
	return M.palette
end

return M
