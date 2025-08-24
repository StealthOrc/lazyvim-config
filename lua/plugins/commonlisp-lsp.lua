-- LSP configuration for Common Lisp
return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    opts = {
      servers = {
        -- Alive-lsp: Common Lisp Language Server
        -- Requires alive-lsp to be installed
        -- Install with: npm install -g @alive-lsp/alive-lsp
        alive_lsp = {
          cmd = { "alive-lsp" },
          filetypes = { "lisp" },
          root_dir = function(fname)
            return vim.fn.getcwd()
          end,
          settings = {},
        },
      },
      setup = {
        alive_lsp = function(_, opts)
          -- Additional setup for alive-lsp if needed
        end,
      },
    },
  },

  -- Mason: Automatically install LSP servers
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Note: alive-lsp needs to be installed manually via npm
        -- as it's not available in Mason registry yet
      },
    },
  },

  -- Alternative: cmp-lisp for completion without LSP
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      -- Add Common Lisp specific completion source
      {
        "cmp-nvim-lua",
        config = function()
          -- Configure completion for Lisp files
          local cmp = require("cmp")
          cmp.setup.filetype({ "lisp" }, {
            sources = cmp.config.sources({
              { name = "nvim_lsp" },
              { name = "buffer" },
              { name = "path" },
            }),
          })
        end,
      },
    },
  },
}