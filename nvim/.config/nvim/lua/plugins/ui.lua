return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        formatters = {
          file = {
            git_status_hl = true,
          },
        },
        sources = {
          explorer = {
            git_status = true,
            -- Keep folders colored by git status even when expanded (like VS Code)
            git_status_open = true,
          },
        },
      },
    },
  },
  {
    "folke/noice.nvim",
    opts = {
      cmdline = {
        view = "cmdline",
      },
      presets = {
        command_palette = false,
      },
    },
  },
}
