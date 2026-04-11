local transparent = true

return {
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    opts = {
      options = {
        transparency = transparent,
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      transparent = transparent,
      styles = {
        sidebars = transparent and "transparent" or "dark",
        floats = transparent and "transparent" or "dark",
      },
    },
  },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      transparent_background = transparent,
      float = {
        transparent = transparent,
        solid = not transparent,
      },
    },
  },
  {
    "sainnhe/everforest",
    priority = 1000,
    init = function()
      vim.g.everforest_transparent_background = transparent and 2 or 0
    end,
  },
  {
    "shaunsingh/nord.nvim",
    priority = 1000,
    init = function()
      vim.g.nord_disable_background = transparent
    end,
  },
  {
    "marko-cerovac/material.nvim",
    priority = 1000,
    opts = {
      disable = {
        background = transparent,
      },
    },
  },
  {
    "bluz71/vim-moonfly-colors",
    priority = 1000,
    init = function()
      vim.g.moonflyTransparent = transparent
    end,
  },
  {
    "EdenEast/nightfox.nvim",
    priority = 1000,
    opts = {
      options = {
        transparent = transparent,
      },
    },
  },
}
