vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "colours"

local ok, err = pcall(require("colours").setup)
if not ok then
	vim.notify("colours.nvim: Failed to load colorscheme\n" .. err, vim.log.levels.ERROR)
end
