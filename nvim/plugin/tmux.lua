if vim.g.did_load_multiplex_plugin then
	return
end
vim.g.did_load_multiplex_plugin = true

local function rex_focus(dir)
	if vim.env.REX_BLOCK then
		vim.fn.system({ "rex", "api", "call", "-s", vim.env.REX_BLOCK,
			"session.focus_direction", string.format('{"direction":"%s","wrap":false}', dir) })
	else
		vim.cmd("TmuxNavigate" .. dir:sub(1, 1):upper() .. dir:sub(2)) -- TmuxNavigateLeft, etc.
	end
end

vim.keymap.set("n", "<C-h>", function() rex_focus("left") end)
vim.keymap.set("n", "<C-j>", function() rex_focus("down") end)
vim.keymap.set("n", "<C-k>", function() rex_focus("up") end)
vim.keymap.set("n", "<C-l>", function() rex_focus("right") end)
