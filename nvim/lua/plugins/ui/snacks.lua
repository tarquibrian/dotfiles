local explorer_ui = {
  position = "right",
  width = 36,
  min_width = 28,
  border = "none",
  border_color = "none",
  top_padding = 1,
  input_border = "bottom",
  input_height = 1,
  input_title = false,
  input_title_pos = "center",
  hidden = false,
  ignored = false,
  follow_file = true,
  signcolumn = "no",
  icon_width = 2,
}

return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  keys = {
    {
      "<leader>e",
      function()
        Snacks.explorer({ cwd = LazyVim.root() })
      end,
      desc = "Explorer (Root Dir)",
    },
    {
      "<leader>E",
      function()
        Snacks.explorer()
      end,
      desc = "Explorer (cwd)",
    },
  },
  ---@type snacks.Config
  opts = {
    -- Explorer tuning values live in `explorer_ui` at the top of this file.
    styles = {
      input = {
        border = explorer_ui.input_border,
      },
    },
    bigfile = { enabled = true },
    dashboard = {
      enabled = true,
      preset = {
        header = [[
        ▗▄▄▄  ▗▄▄▄▖▗▖  ▗▖ ▗▄▖ ▗▖  ▗▖▗▄▄▄▄▖▗▄▄▄▖▗▄▄▖ ▗▄▄▄▖
        ▐▌  █ ▐▌   ▐▌  ▐▌▐▌ ▐▌▐▛▚▖▐▌   ▗▞▘  █  ▐▌ ▐▌▐▌   
        ▐▌  █ ▐▛▀▀▘▐▌  ▐▌▐▛▀▜▌▐▌ ▝▜▌ ▗▞▘    █  ▐▛▀▚▖▐▛▀▀▘
        ▐▙▄▄▀ ▐▙▄▄▖ ▝▚▞▘ ▐▌ ▐▌▐▌  ▐▌▐▙▄▄▄▖▗▄█▄▖▐▌ ▐▌▐▙▄▄▖

        ]],
      },
    },
    explorer = {
      enabled = true,
      replace_netrw = true,
    },
    indent = { enabled = true },
    input = { enabled = true },
    picker = {
      enabled = true,
      sources = {
        explorer = {
          auto_close = false,
          follow_file = explorer_ui.follow_file,
          focus = "list",
          hidden = explorer_ui.hidden,
          ignored = explorer_ui.ignored,
          jump = { close = false },
          layout = {
            preset = "sidebar",
            preview = false,
            layout = {
              position = explorer_ui.position,
              width = explorer_ui.width,
              min_width = explorer_ui.min_width,
              row = explorer_ui.top_padding,
              border = explorer_ui.border,
              box = "vertical",
              {
                win = "input",
                height = explorer_ui.input_height,
                border = explorer_ui.input_border,
                title = explorer_ui.input_title and "{title} {live} {flags}" or nil,
                title_pos = explorer_ui.input_title_pos,
              },
              { win = "list", border = "none" },
            },
          },
          formatters = {
            file = {
              filename_first = true,
              truncate = "center",
              icon_width = explorer_ui.icon_width,
              git_status_hl = true,
            },
            severity = {
              pos = "right",
            },
          },
          win = {
            input = {
              border = explorer_ui.input_border,
              wo = {},
              keys = {
                ["<Esc>"] = { "close", mode = { "n", "i" } },
              },
            },
            list = {
              wo = {
                number = false,
                relativenumber = false,
                signcolumn = explorer_ui.signcolumn,
              },
            },
          },
        },
      },
    },
    notifier = { enabled = false },
    quickfile = { enabled = true },
    scope = { enabled = true },
    scroll = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
  },
}
