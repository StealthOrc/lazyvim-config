-- Common Lisp support for Neovim
return {
  -- vlime: Vim Lisp Development Environment
  -- Excellent Common Lisp support with Swank/SLIME integration
  {
    "vlime/vlime",
    ft = { "lisp" },
    config = function()
      vim.g.vlime_leader = ","
      vim.g.vlime_enable_autodoc = true
      vim.g.vlime_window_settings = {
        sldb = {
          pos = "botright",
          size = 10,
          vertical = false,
        },
        repl = {
          pos = "botright", 
          size = 15,
          vertical = false,
        },
      }
      -- Windows specific settings
      if vim.fn.has('win32') == 1 then
        vim.g.vlime_cl_impl = "sbcl"
      end
    end,
  },

  -- Parinfer for automatic parenthesis management
  {
    "gpanders/nvim-parinfer",
    ft = { "lisp", "scheme", "clojure" },
    enabled = false, -- Disable for now as it can conflict
  },

  -- Rainbow delimiters using nvim-treesitter
  {
    "HiPhish/rainbow-delimiters.nvim",
    dependencies = "nvim-treesitter/nvim-treesitter",
    ft = { "lisp", "scheme", "clojure" },
    config = function()
      require("rainbow-delimiters.setup").setup({
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      })
    end,
  },
}