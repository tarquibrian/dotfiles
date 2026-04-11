return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        sourcekit = {
          cmd = { "xcrun", "sourcekit-lsp" },
          root_dir = function(fname)
            local util = require("lspconfig.util")
            return util.root_pattern("buildServer.json", "*.xcodeproj", "*.xcworkspace", ".git")(fname)
          end,
        },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = function(_, opts)
      local ensure = {
        "swift",
        "lua",
        "vim",
        "bash",
        "json",
        "yaml",
      }

      opts.ensure_installed = opts.ensure_installed or {}
      for _, parser in ipairs(ensure) do
        if not vim.tbl_contains(opts.ensure_installed, parser) then
          table.insert(opts.ensure_installed, parser)
        end
      end
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.swift = { "swiftformat" }

      local prettier_filetypes = {
        "astro",
        "css",
        "html",
        "javascript",
        "javascriptreact",
        "less",
        "scss",
        "svelte",
        "typescript",
        "typescriptreact",
        "vue",
      }

      for _, ft in ipairs(prettier_filetypes) do
        opts.formatters_by_ft[ft] = { "prettier" }
      end
    end,
  },
  {
    "mfussenegger/nvim-lint",
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = lint.linters_by_ft or {}
      lint.linters_by_ft.swift = { "swiftlint" }

      local group = vim.api.nvim_create_augroup("user_swift_lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
        group = group,
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}
