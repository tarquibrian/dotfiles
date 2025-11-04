return {
  {
    "mason-org/mason-lspconfig.nvim",
    event = "BufReadPost",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "jsonls",
        "eslint",
        "html",
        "cssls",
        "emmet_ls",
        -- "tailwindcss",
        "astro",
      },
      automatic_installation = true,
    },
  },
  -- {
  --   "neovim/nvim-lspconfig",
  --   -- dependencies = { "saghen/blink.cmp" },
  --   opts = {
  --     servers = {
  --       copilot = { enabled = true },
  --     },
  --     sources = {
  --       providers = {
  --         lsp = {
  --           enabled = true,
  --           name = "lsp",
  --           module = "blink.cmp.source.lsp",
  --           kind = "LSP",
  --           score_offset = 1000,
  --         },
  --       },
  --     },
  --   },
  --
  --   config = function()
  --     local capabilities = require("blink.cmp").get_lsp_capabilities()
  --     local lspconfig = require("lspconfig")
  --
  --     lspconfig["lua_ls"].setup({ capabilities = capabilities })
  --     lspconfig["ts_ls"].setup({ capabilities = capabilities })
  --   end,
  -- },
}
