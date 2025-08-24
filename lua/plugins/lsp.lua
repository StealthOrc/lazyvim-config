return {
  "neovim/nvim-lspconfig",
  event = "LazyFile",
  dependencies = {
    "mason.nvim",
    { "williamboman/mason-lspconfig.nvim", config = function() end },
  },
  config = function(_, opts)
    vim.lsp.config("delphi_ls", {
      -- Server-specific settings. See `:help lsp-quickstart`
      settings = {
        ["delphi_ls"] = {
          on_attach = function(client)
            local lsp_config = vim.fs.find(function(name)
              return name:match(".*%.delphilsp.json$")
            end, { type = "file", path = client.config.root_dir, upward = false })[1]

            if lsp_config then
              client.config.settings = { settingsFile = lsp_config }
              client.notify("workspace/didChangeConfiguration", { settings = client.config.settings })
            else
              vim.notify_once("delphi_ls: '*.delphilsp.json' config file not found")
            end
          end,
        },
      },
    })
    vim.lsp.enable("gdscript")
  end,
}
