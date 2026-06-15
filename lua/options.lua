local opt = vim.opt

vim.env.PATH = vim.env.HOME .. "/.cargo/bin:" .. vim.env.PATH

opt.swapfile = false
opt.wildignorecase = true
opt.tabstop = 4
opt.softtabstop = 4
opt.number = true
opt.relativenumber = true
