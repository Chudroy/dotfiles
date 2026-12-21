-- Security hardening for Mason: keep :Mason (<leader>cm) available for explicit
-- manual installs, but disable silent background auto-downloads from registries.
return {
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = {}
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = {}
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      for server, server_opts in pairs(opts.servers) do
        if server ~= "*" and type(server_opts) == "table" then
          server_opts.mason = false
        elseif server ~= "*" and server_opts == true then
          opts.servers[server] = { mason = false }
        end
      end
    end,
  },
}
