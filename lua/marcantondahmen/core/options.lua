local opt = vim.opt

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

	local group = vim.api.nvim_create_augroup('madRemoteClipboard', { clear = true })

	vim.api.nvim_create_autocmd('TextYankPost', {
		group = group,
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

-- reload buffer when entering or gaining focus and clear command line
vim.cmd([[
	augroup madCoreOptions
		autocmd!
		autocmd FocusGained,BufEnter * checktime
		autocmd CmdlineLeave : echo ''
	augroup end
]])
