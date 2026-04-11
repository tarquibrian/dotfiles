return {
  {
    "luckasRanarison/tailwind-tools.nvim",
    name = "tailwind-tools",
    build = ":UpdateRemotePlugins",
    ft = {
      "astro",
      "css",
      "heex",
      "html",
      "javascript",
      "javascriptreact",
      "svelte",
      "templ",
      "typescript",
      "typescriptreact",
      "vue",
    },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-telescope/telescope.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      server = {
        override = false,
      },
      document_color = {
        enabled = false,
        kind = "inline",
      },
      conceal = {
        enabled = false,
      },
    },
    keys = {
      { "<leader>ttc", "<cmd>TailwindColorToggle<cr>", desc = "Tailwind Toggle Color" },
      { "<leader>tts", "<cmd>TailwindSort<cr>", desc = "Tailwind Sort Classes" },
      { "<leader>ttS", "<cmd>TailwindSortSelection<cr>", mode = "x", desc = "Tailwind Sort Selection" },
      { "<leader>ttx", "<cmd>TailwindConcealToggle<cr>", desc = "Tailwind Toggle Conceal" },
      { "<leader>ttf", "<cmd>Telescope tailwind classes<cr>", desc = "Tailwind File Classes" },
      { "[t", "<cmd>TailwindPrevClass<cr>", desc = "Tailwind Prev Class" },
      { "]t", "<cmd>TailwindNextClass<cr>", desc = "Tailwind Next Class" },
    },
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>tt", group = "Tailwind" },
      },
    },
  },
}
