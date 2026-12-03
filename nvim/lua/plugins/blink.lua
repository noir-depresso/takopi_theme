return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      preset = "default",
      ["<Tab>"] = { "select_and_accept", "fallback" },
      ["<S-Tab>"] = { "select_next", "fallback" },
      ["<C-e>"] = { "hide", "fallback" },
    },
  },
}
