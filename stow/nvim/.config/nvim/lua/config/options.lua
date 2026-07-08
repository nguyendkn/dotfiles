-- Editor options for IDE experience
local opt = vim.opt

-- Appearance
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.cursorline = true
opt.showmode = false
opt.cmdheight = 1
opt.laststatus = 3

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.wrap = false
opt.breakindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- Files
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.updatetime = 250
opt.timeoutlen = 300

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Clipboard (system clipboard via pbcopy/pbpaste on macOS)
opt.clipboard = "unnamedplus"

-- Misc
opt.completeopt = "menu,menuone,noselect"
opt.mouse = "a"
opt.hidden = true
opt.history = 1000
opt.wildmenu = true
opt.wildmode = "longest:full,full"
