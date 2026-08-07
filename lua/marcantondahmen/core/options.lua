local opt = vim.opt
local madCoreOptionsGroup = vim.api.nvim_create_augroup('madCoreOptions', { clear = true })

-- line numbers
opt.relativenumber = true
opt.number = true

-- tabs & indents
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = false
opt.autoindent = true

-- line wrapping
opt.wrap = false

-- folding
opt.foldmethod = 'indent'
opt.foldlevel = 99
opt.fdc = '0'

-- search
opt.ignorecase = true
opt.smartcase = true

-- cursor line
opt.cursorline = true

-- appearance
opt.termguicolors = true
opt.background = 'dark'
opt.signcolumn = 'yes'

-- backspace
opt.backspace = 'indent,eol,start'

-- clipboard
vim.opt.clipboard = 'unnamedplus'

if vim.env.SSH_CONNECTION then
	vim.opt.clipboard = ''

	vim.g.clipboard = {
		name = 'OSC 52',
		copy = {
			['+'] = require('vim.ui.clipboard.osc52').copy('+'),
			['*'] = require('vim.ui.clipboard.osc52').copy('*'),
		},
		paste = {
			['+'] = function()
				return { '', '' }
			end,
			['*'] = function()
				return { '', '' }
			end,
		},
	}

	vim.api.nvim_create_autocmd('TextYankPost', {
		group = madCoreOptionsGroup,
		callback = function()
			if vim.v.event.operator == 'y' then
				vim.fn.setreg('+', vim.fn.getreg('"'))
			end
		end,
	})
end

-- split windows
opt.splitright = true
opt.splitbelow = true

-- word char
opt.iskeyword:append('-')

-- other
opt.scrolloff = 8 -- minimal number of screen lines to keep above and below the cursor
opt.showmode = false
opt.swapfile = false
opt.fixeol = true

-- Automad and pg filetypes
vim.filetype.add({
	filename = {
		data = 'json',
		index = 'json',
	},
	extension = {
		pg = 'sql',
	},
})

-- reload buffer when entering or gaining focus
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, {
	group = madCoreOptionsGroup,
	callback = function()
		vim.cmd.checktime()
	end,
})

-- clear command line
vim.api.nvim_create_autocmd('CmdlineLeave', {
	group = madCoreOptionsGroup,
	pattern = ':',
	callback = function()
		vim.cmd.echo("''")
	end,
})

-- open file at last cursor position
vim.api.nvim_create_autocmd('BufReadPost', {
	group = madCoreOptionsGroup,
	pattern = { '*' },
	callback = function()
		local mark = vim.api.nvim_buf_get_mark(0, '"')
		local lcount = vim.api.nvim_buf_line_count(0)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- highlight yanked text
vim.api.nvim_create_autocmd('TextYankPost', {
	group = madCoreOptionsGroup,
	callback = function()
		vim.highlight.on_yank()
	end,
})
