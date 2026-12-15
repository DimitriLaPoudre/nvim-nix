if vim.g.did_load_multiplex_plugin then
	return
end
vim.g.did_load_multiplex_plugin = true

local function multiplex_navigate(dir)
	local directions = {
		left  = "h",
		right = "l",
		up    = "k",
		down  = "j",
	}
	local key = directions[dir]
	if key == nil then
		error("invalid direction: '" .. dir .. "'", 0)
	end

	local before = vim.api.nvim_get_current_win()
	vim.cmd.wincmd(key)
	local after = vim.api.nvim_get_current_win()
	if before == after then
		if vim.env.REX_BLOCK then
			vim.fn.system({ "rex", "api", "call", "-s", vim.env.REX_BLOCK,
				"session.focus_direction", string.format('{"direction":"%s","wrap":false}', dir) })
		else
			-- vim.cmd("TmuxNavigate" .. dir:sub(1, 1):upper() .. dir:sub(2))
		end
	end
end

vim.api.nvim_create_user_command("MultiplexNavigate", function(opts)
	local dir = opts.args
	multiplex_navigate(dir)
end, {
	nargs = "1",
	complete = function(...) return { "left", "right", "up", "down" } end,
	desc = "Navigate to next pane in the selected direction",
})

vim.keymap.set("n", "<C-h>", "<cmd>MultiplexNavigate left<CR>")
vim.keymap.set("n", "<C-j>", "<cmd>MultiplexNavigate down<CR>")
vim.keymap.set("n", "<C-k>", "<cmd>MultiplexNavigate up<CR>")
vim.keymap.set("n", "<C-l>", "<cmd>MultiplexNavigate right<CR>")
