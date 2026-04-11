return {
  "folke/noice.nvim",
  event = "VeryLazy",
  opts = {
    popupmenu = {
      enabled = false,
    },
    cmdline = {
      enabled = true,
      view = "cmdline",
    },
    messages = {
      enabled = true,
    },
    notify = {
      enabled = true,
    },
    presets = {
      bottom_search = true,
      command_palette = true,
      long_message_to_split = true,
      inc_rename = false,
      lsp_doc_border = false,
    },
    lsp = {
      progress = {
        enabled = true,
        view = "mini",
      },
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = false,
        ["vim.lsp.util.stylize_markdown"] = false,
        ["cmp.entry.get_documentation"] = false,
      },
      hover = {
        enabled = true,
      },
      signature = {
        enabled = true,
        auto_open = {
          enabled = true,
          trigger = true,
          luasnip = true,
          throttle = 50,
        },
      },
      message = {
        enabled = true,
        view = "notify",
      },
    },
    views = {
      cmdline = {
        backend = "popup",
        border = { style = "none" },
        position = { col = 0, row = "100%" },
        relative = "editor",
        size = { height = "auto", width = "100%" },
        win_options = {
          winhighlight = {
            Normal = "NoiceCmdline",
          },
        },
      },
      mini = {
        timeout = 2000,
        win_options = {
          winblend = 30,
        },
      },
      notify = {
        backend = { "snacks", "notify" },
        fallback = "mini",
        format = "notify",
        merge = false,
        replace = true,
      },
    },
  },
  dependencies = {
    "MunifTanjim/nui.nvim",
    "rcarriga/nvim-notify",
  },
}
