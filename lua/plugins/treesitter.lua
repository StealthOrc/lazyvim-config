return {
  -- ensure gcc is installed for target machine e.g. gcc win64 etc.
  "nvim-treesitter",
  opts = {
    ensure_installed = {
      "pascal",
      "commonlisp",
      "scheme",
    },
  },
}
