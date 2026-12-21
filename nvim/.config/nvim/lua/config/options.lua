-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Rounded borders on floating windows (native in Neovim 0.11+)
vim.o.winborder = "rounded"

-- Keep 8 lines of context visible above/below the cursor while scrolling
vim.opt.scrolloff = 8

-- Spellchecking: American English, British English, and Spanish (Spain)
vim.opt.spell = true
vim.opt.spelllang = { "en_us", "en_gb", "es_es" }

-- Security: prevent untrusted files or repos from running modelines or local .nvim.lua
vim.opt.modeline = false
vim.opt.modelines = 0
vim.opt.exrc = false
