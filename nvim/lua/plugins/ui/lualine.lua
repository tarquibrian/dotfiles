return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = function(_, opts)
    local function xcodebuild_status()
      local status = vim.g.xcodebuild_last_status
      if not status or status == "" then
        return ""
      end
      return "Xcode " .. status
    end

    local function xcodebuild_device()
      local platform = vim.g.xcodebuild_platform
      local name = vim.g.xcodebuild_device_name
      if not platform or not name or name == "" then
        return ""
      end

      local icon = "ios"
      if platform == "macOS" then
        icon = "mac"
      elseif platform:match("watch") then
        icon = "watch"
      elseif platform:match("tv") then
        icon = "tv"
      elseif platform:match("vision") then
        icon = "vision"
      end

      local os = vim.g.xcodebuild_os
      if os and os ~= "" then
        return icon .. " " .. name .. " (" .. os .. ")"
      end
      return icon .. " " .. name
    end

    opts.options = vim.tbl_deep_extend("force", opts.options or {}, {
      theme = "auto",
    })

    opts.sections = opts.sections or {}
    opts.sections.lualine_x = opts.sections.lualine_x or {}
    table.insert(opts.sections.lualine_x, {
      xcodebuild_status,
      cond = function()
        return vim.g.xcodebuild_last_status ~= nil and vim.g.xcodebuild_last_status ~= ""
      end,
      color = { fg = "#7aa2f7" },
    })
    table.insert(opts.sections.lualine_x, {
      xcodebuild_device,
      cond = function()
        return vim.g.xcodebuild_device_name ~= nil and vim.g.xcodebuild_device_name ~= ""
      end,
      color = { fg = "#e0af68" },
    })

    return opts
  end,
}
