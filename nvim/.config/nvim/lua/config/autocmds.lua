-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`

-- Prevent secrets from leaking into swap, backup, or persistent undo files on disk
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  group = vim.api.nvim_create_augroup("security_no_persist_secrets", { clear = true }),
  pattern = {
    ".env",
    ".env.*",
    "*.env",
    "*.pem",
    "*.key",
    "*.p12",
    "*.pfx",
    "*secret*",
    "*token*",
    "/tmp/*",
  },
  callback = function()
    vim.opt_local.swapfile = false
    vim.opt_local.backup = false
    vim.opt_local.writebackup = false
    vim.opt_local.undofile = false
  end,
})

-- Theme-adaptive git status colors for folders & filenames in Snacks Explorer
local function set_git_explorer_highlights()
  local hl = vim.api.nvim_set_hl
  hl(0, "SnacksPickerGitStatusUntracked", { link = "Added" })
  hl(0, "SnacksPickerGitStatusAdded", { link = "Added" })
  hl(0, "SnacksPickerGitStatusStaged", { link = "DiagnosticOk" })
  hl(0, "SnacksPickerGitStatusModified", { link = "DiagnosticWarn" })
  hl(0, "SnacksPickerGitStatusRenamed", { link = "DiagnosticInfo" })
  hl(0, "SnacksPickerGitStatusCopied", { link = "DiagnosticInfo" })
  hl(0, "SnacksPickerGitStatusDeleted", { link = "Removed" })
  hl(0, "SnacksPickerGitStatusUnmerged", { link = "DiagnosticError" })
  hl(0, "SnacksPickerGitStatusIgnored", { link = "NonText" })
end

set_git_explorer_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("git_explorer_highlights", { clear = true }),
  callback = set_git_explorer_highlights,
})
