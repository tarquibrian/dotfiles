return {
  {
    "saghen/blink.cmp",
    optional = true,
    dependencies = {
      {
        "fang2hou/blink-copilot",
        opts = {
          max_completions = 1, -- Global default for max completions
          max_attempts = 2, -- Global default for max attempts
          kind_name = "Copilot", ---@type string | false
          kind_icon = " ", ---@type string | false
        },
      },
      "Kaiser-Yang/blink-cmp-avante",
    },
    opts = {
      completion = {
        menu = {
          winblend = 10,
          -- winblend = vim.o.pumblend,
        },
        ghost_text = {
          enabled = true,
        },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer", "copilot", "avante" },
        providers = {
          avante = {
            module = "blink-cmp-avante",
            name = "Avante",
            opts = {},
          },
          copilot = {
            name = "copilot",
            module = "blink-copilot",
            score_offset = 100,
            async = true,
            opts = {
              max_completions = 3,
              max_attempts = 2,
              debounce = 150,
              auto_refresh = {
                backward = true,
                forward = true,
              },
            },
          },
        },
      },
      signature = {
        window = {
          winblend = vim.o.pumblend,
        },
      },
      keymap = {
        preset = "default",
        ["<C-l>"] = { "accept", "fallback" },
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide" },
      },
    },
    -- config = function(_, opts)
    --   -- require("cmp").setup(opts)
    --   vim.api.nvim_set_hl(0, "AvanteSidebarWinSeparator", {
    --     fg = "#444444", -- Color de la línea divisoria (Ej: Azul brillante para visibilidad)
    --   })
    --   vim.api.nvim_set_hl(0, "AvanteSidebarWinHorizontalSeparator", {
    --     fg = "#444444", -- Color de la línea divisoria (Ej: Azul brillante para visibilidad)
    --   })
    --   vim.api.nvim_set_hl(0, "AvantePromptInput", {
    --     fg = "#444444",
    --   })
    --   vim.api.nvim_set_hl(0, "AvantePromptInputBorder", {
    --     fg = "#444444",
    --   })
    -- end,
  },
}
