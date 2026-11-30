vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt

-- ui
opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.showmode = false
opt.laststatus = 3
opt.cmdheight = 1
opt.pumheight = 12
opt.winborder = "rounded"
opt.shortmess:append("sI")
opt.fillchars = { eob = " ", fold = " ", diff = "╱", vert = "│" }
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- window title
opt.title = true
opt.titlestring = "\u{e7c5}  nvim │ %t %m"

-- behaviour
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.confirm = true
opt.splitright = true
opt.splitbelow = true
opt.virtualedit = "block"
opt.inccommand = "split"
opt.completeopt = { "menu", "menuone", "noselect" }

-- search
opt.ignorecase = true
opt.smartcase = true

-- indent
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true

-- files
opt.undofile = true
opt.swapfile = false

-- timing
opt.updatetime = 200
opt.timeoutlen = 300
