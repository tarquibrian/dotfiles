return {
  "saghen/blink.cmp",
  version = "*",
  opts = {
    fuzzy = {
      implementation = "prefer_rust",
    },
    sources = {
      default = { "lsp", "path", "buffer", "snippets" },
    },
    completion = {
      menu = {
        winblend = vim.o.pumblend,
      },
      ghost_text = {
        enabled = false,
      },
    },
    signature = {
      window = {
        winblend = vim.o.pumblend,
      },
    },
    keymap = {
      preset = "default",
      ["<Tab>"] = { "accept", "fallback" },
      ["<C-n>"] = { "select_next", "fallback" },
      ["<C-p>"] = { "select_prev", "fallback" },
      ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
    },
  },
}
