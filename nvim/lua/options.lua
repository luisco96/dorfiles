local opt = vim.opt

opt.number         = true
opt.relativenumber = true
opt.tabstop        = 2        -- C++ often uses 2-space indent
opt.shiftwidth     = 2
opt.expandtab      = true
opt.signcolumn     = "yes:1"
opt.colorcolumn    = "100"    -- common C++ line limit
opt.wrap           = false
opt.scrolloff      = 8
opt.undofile       = true
opt.termguicolors  = true
opt.completeopt    = { "menuone", "popup", "noinsert" }
opt.winborder      = "rounded"  -- new in 0.12
vim.opt.foldlevel = 99      -- open almost everything by default
vim.opt.foldlevelstart = 99 -- same, but for newly opened buffers
