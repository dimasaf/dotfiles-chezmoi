-- Options are loaded before lazy.nvim starts.
-- LazyVim defaults: ~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/config/options.lua

-- LazyVim already sets g:mapleader to space; only the localleader differs here.
vim.g.maplocalleader = " "

-- LazyVim turns these on; we want them off by default.
vim.g.snacks_animate = false -- no animations (LazyVim: true). <leader>ua toggles back on
vim.opt.smoothscroll = false -- no smooth line scrolling (LazyVim: true)
vim.diagnostic.enable(false) -- no diagnostics rendered (LazyVim: on). <leader>ud toggles back on
