return {
  "folke/noice.nvim",
  enabled = true,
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
    health = {
      checker = true,
    },
    router = {
      enabled = false,
    },
    presets = {
      bottom_search = true, -- use a classic bottom cmdline for search
      command_palette = true, -- position the cmdline and popupmenu together
      long_message_to_split = true, -- long messages will be sent to a split
      inc_rename = false, -- enables an input dialog for inc-rename.nvim
      lsp_doc_border = false, -- add a border to hover docs and signature help
    },
    -- views = {
    --   notify = {
    --     replace = true,
    --   },
    -- },
    format = {
      cmdline = {},
      confirm = {
        hl_group = {
          choice = "NoiceFormatConfirm",
          default_choice = "NoiceFormatConfirmDefault",
        },
      },
      data = {},
      date = {
        format = "%X",
        hl_group = "NoiceFormatDate",
      },
      debug = {
        enabled = true,
      },
      event = {
        hl_group = "NoiceFormatEvent",
      },
      kind = {
        hl_group = "NoiceFormatKind",
      },
      level = {
        hl_group = {
          debug = "NoiceFormatLevelDebug",
          error = "NoiceFormatLevelError",
          info = "NoiceFormatLevelInfo",
          off = "NoiceFormatLevelOff",
          trace = "NoiceFormatLevelTrace",
          warn = "NoiceFormatLevelWarn",
        },
        icons = {
          error = " ",
          info = " ",
          warn = " ",
        },
      },
      message = {},
      progress = {
        align = "left",
        contents = {},
        hl_group = "NoiceFormatProgressTodo",
        hl_group_done = "NoiceFormatProgressDone",
        key = "progress",
        width = 20,
      },
      spinner = {
        name = "dots",
      },
      text = {},
      title = {
        hl_group = "NoiceFormatTitle",
      },
    },
    lsp = {
      progress = {
        enabled = true,
        -- Lsp Progress is formatted using the builtins for lsp_progress. See config.format.builtin
        -- See the section on formatting for more details on how to customize.
        --- @type NoiceFormat|string
        format = "lsp_progress",
        --- @type NoiceFormat|string
        format_done = "lsp_progress_done",
        throttle = 1000 / 30, -- frequency to update lsp progress message
        view = "mini",
      },
      override = {
        -- override the default lsp markdown formatter with Noice
        ["vim.lsp.util.convert_input_to_markdown_lines"] = false,
        -- override the lsp markdown formatter with Noice
        ["vim.lsp.util.stylize_markdown"] = false,
        -- override cmp documentation with Noice (needs the other options to work)
        ["cmp.entry.get_documentation"] = false,
      },
      hover = {
        enabled = true,
        silent = false, -- set to true to not show a message if hover is not available
        view = nil, -- when nil, use defaults from documentation
        ---@type NoiceViewOptions
        opts = {}, -- merged with defaults from documentation
      },
      signature = {
        enabled = true,
        auto_open = {
          enabled = true,
          trigger = true, -- Automatically show signature help when typing a trigger character from the LSP
          luasnip = true, -- Will open signature help when jumping to Luasnip insert nodes
          throttle = 50, -- Debounce lsp signature help request by 50ms
        },
        view = nil, -- when nil, use defaults from documentation
        ---@type NoiceViewOptions
        opts = {}, -- merged with defaults from documentation
      },
      message = {
        -- Messages shown by lsp servers
        enabled = true,
        view = "notify",
        opts = {},
      },
      -- defaults for hover and signature help
      documentation = {
        view = "hover",
        ---@type NoiceViewOptions
        opts = {
          lang = "markdown",
          replace = true,
          render = "plain",
          format = { "{message}" },
          win_options = { concealcursor = "n", conceallevel = 3 },
        },
      },
    },
    views = {
      cmdline = {
        backend = "popup",
        border = {
          style = "none",
        },
        position = {
          col = 0,
          row = "100%",
        },
        relative = "editor",
        size = {
          height = "auto",
          width = "100%",
        },
        win_options = {
          winhighlight = {
            CurSearch = "",
            IncSearch = "",
            Normal = "NoiceCmdline",
            Search = "",
          },
        },
      },
      cmdline_input = {
        border = {
          padding = { 0, 1 },
          style = "rounded",
        },
        view = "cmdline_popup",
      },
      cmdline_output = {
        format = "details",
        view = "split",
      },
      cmdline_popup = {
        backend = "popup",
        border = {
          padding = { 0, 1 },
          style = "rounded",
        },
        enter = false,
        focusable = false,
        position = {
          col = "50%",
          row = 3,
        },
        relative = "editor",
        size = {
          height = "auto",
          min_width = 60,
          width = "auto",
        },
        win_options = {
          cursorline = false,
          foldenable = false,
          winbar = "",
          winhighlight = {
            CurSearch = "",
            FloatBorder = "NoiceCmdlinePopupBorder",
            FloatTitle = "NoiceCmdlinePopupTitle",
            IncSearch = "",
            Normal = "NoiceCmdlinePopup",
            Search = "",
          },
        },
        zindex = 200,
      },
      cmdline_popupmenu = {
        border = {
          padding = { 0, 1 },
          style = "rounded",
        },
        position = {
          col = "50%",
          row = 6,
        },
        relative = "editor",
        size = {
          height = "auto",
          max_height = 15,
          width = 60,
        },
        view = "popupmenu",
        win_options = {
          winhighlight = {
            FloatBorder = "NoiceCmdlinePopupBorder",
            Normal = "Normal",
          },
        },
        zindex = 200,
      },
      confirm = {
        align = "center",
        backend = "popup",
        border = {
          padding = { 0, 1 },
          style = "rounded",
          text = {
            top = " Confirm ",
          },
        },
        enter = false,
        focusable = false,
        format = { "{confirm}" },
        position = {
          col = "50%",
          row = 3,
        },
        relative = "editor",
        size = "auto",
        win_options = {
          foldenable = false,
          winbar = "",
          winhighlight = {
            FloatBorder = "NoiceConfirmBorder",
            Normal = "NoiceConfirm",
          },
        },
        zindex = 210,
      },
      hover = {
        anchor = "auto",
        border = {
          padding = { 0, 2 },
          style = "none",
        },
        enter = false,
        position = {
          col = 0,
          row = 1,
        },
        relative = "cursor",
        size = {
          height = "auto",
          max_height = 20,
          max_width = 120,
          width = "auto",
        },
        view = "popup",
        win_options = {
          linebreak = true,
          wrap = true,
        },
        zindex = 45,
      },
      messages = {
        enter = true,
        view = "split",
      },
      mini = {
        align = "message-righ",
        backend = "mini",
        border = {
          style = "none",
        },
        focusable = false,
        position = {

          col = "0%",
          row = -1,
        },
        relative = "editor",
        reverse = true,
        size = {
          height = "auto",
          max_height = 10,
          width = "auto",
        },
        timeout = 2000,
        win_options = {
          foldenable = false,
          winbar = "",
          winblend = 30,
          winhighlight = {
            CurSearch = "",
            IncSearch = "",
            Normal = "NoiceMini",
            Search = "",
          },
        },
        zindex = 60,
      },
      notify = {
        backend = { "snacks", "notify" },
        fallback = "mini",
        format = "notify",
        merge = false,
        replace = true,
      },
      popup = {
        backend = "popup",
        border = {
          style = "rounded",
        },
        close = {
          events = { "BufLeave" },
          keys = { "q" },
        },
        enter = true,
        position = "50%",
        relative = "editor",
        size = {
          height = "20",
          width = "120",
        },
        win_options = {
          foldenable = false,
          winbar = "",
          winhighlight = {
            FloatBorder = "NoicePopupBorder",
            Normal = "NoicePopup",
          },
        },
      },
      popupmenu = {
        border = {
          padding = { 0, 1 },
        },
        position = "auto",
        relative = "editor",
        size = {
          height = "auto",
          max_height = 20,
          width = "auto",
        },
        win_options = {
          cursorline = true,
          cursorlineopt = "line",
          foldenable = false,
          winbar = "",
          winhighlight = {
            CursorLine = "NoicePopupmenuSelected",
            FloatBorder = "NoicePopupmenuBorder",
            Normal = "NoicePopupmenu",
            PmenuMatch = "NoicePopupmenuMatch",
          },
        },
        zindex = 65,
      },
      split = {
        backend = "split",
        close = {
          keys = { "q" },
        },
        enter = false,
        position = "bottom",
        relative = "editor",
        size = "20%",
        win_options = {
          winhighlight = {
            FloatBorder = "NoiceSplitBorder",
            Normal = "NoiceSplit",
          },
          wrap = true,
        },
      },
      virtualtext = {
        backend = "virtualtext",
        format = { "{message}" },
        hl_group = "NoiceVirtualText",
      },
      vsplit = {
        position = "right",
        view = "split",
      },
    },
  },
  dependencies = {
    -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
    "MunifTanjim/nui.nvim",
    -- OPTIONAL:
    --   `nvim-notify` is only needed, if you want to use the notification view.
    --   If not available, we use `mini` as the fallback
    "rcarriga/nvim-notify",
  },
}
