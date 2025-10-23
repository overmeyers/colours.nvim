vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "colours"

if not vim.g.colours_loaded then
	local ok, err = pcall(require("colours").setup)
	if not ok then
		vim.notify("colours.nvim: Failed to load colorscheme\n" .. err, vim.log.levels.ERROR)
	end
end
