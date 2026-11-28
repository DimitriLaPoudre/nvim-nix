-- Exit if the language server isn't available
if vim.fn.executable('pyright-langserver') ~= 1 then
	return
end

vim.lsp.enable({ "pyright" })
