-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Open the LazyVim dashboard with :home (or :Home)
vim.api.nvim_create_user_command("Home", function()
  Snacks.dashboard()
end, { desc = "Open LazyVim Dashboard (Home)" })

-- Neovim requires user commands to start with an uppercase letter, so expand
-- lowercase `:home` only when it is the entire Ex command (never in paths or `/home`).
vim.cmd([[
  cnoreabbrev <expr> home (getcmdtype() == ':' && getcmdline() ==# 'home') ? 'Home' : 'home'
]])
