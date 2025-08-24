return {
  "blink.cmp",
  build = "cargo build --release",
  opts = {
    fuzzy = { implementation = "rust" },
    keymap = {
      preset = "default",
    },
  },
}
