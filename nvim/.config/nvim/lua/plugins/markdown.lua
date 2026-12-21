-- Point markdownlint-cli2 (both nvim-lint and conform.nvim) to ~/.markdownlint-cli2.jsonc
-- because markdownlint-cli2 does not search parent directories above cwd by default.
local global_config = vim.fn.expand("~/.markdownlint-cli2.jsonc")

return {
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          args = { "--config", global_config, "-" },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", global_config },
        },
      },
    },
  },
}
