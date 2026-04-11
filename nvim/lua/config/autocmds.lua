-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

local function get_fg(group)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
  if not ok or not hl or not hl.fg then
    return nil
  end
  return string.format("#%06x", hl.fg)
end

local function apply_custom_highlights()
  local set = vim.api.nvim_set_hl

  local border_color = get_fg("FloatBorder") or get_fg("WinSeparator") or get_fg("Comment") or "#666666"
  local accent_color = get_fg("Directory") or get_fg("Identifier") or border_color
  local muted_color = get_fg("Comment") or border_color

  set(0, "WinSeparator", { fg = border_color, bg = "NONE" })
  set(0, "FloatBorder", { fg = border_color, bg = "NONE" })
  set(0, "SnacksPickerFloatBorder", { fg = border_color, bg = "NONE" })
  set(0, "SnacksPickerBoxFloatBorder", { fg = border_color, bg = "NONE" })
  set(0, "SnacksPickerInputFloatBorder", { fg = border_color, bg = "NONE" })
  set(0, "SnacksPickerListFloatBorder", { fg = border_color, bg = "NONE" })
  set(0, "SnacksPickerPreviewFloatBorder", { fg = border_color, bg = "NONE" })
  set(0, "SnacksPickerInputBorder", { fg = border_color, bg = "NONE" })

  set(0, "TelescopeBorder", { fg = border_color, bg = "NONE" })
  set(0, "AvanteSidebarWinSeparator", { fg = border_color })
  set(0, "AvanteSidebarWinHorizontalSeparator", { fg = border_color })
  set(0, "AvantePromptInputBorder", { fg = border_color })

  set(0, "SnacksPickerDirectory", { fg = accent_color, bold = true })
  set(0, "SnacksPickerTree", { fg = muted_color })
end

local highlights_group = vim.api.nvim_create_augroup("user_custom_highlights", { clear = true })

vim.api.nvim_create_autocmd("ColorScheme", {
  group = highlights_group,
  callback = apply_custom_highlights,
})

apply_custom_highlights()
