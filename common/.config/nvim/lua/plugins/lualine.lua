-- based off https://github.com/nvim-lualine/lualine.nvim/wiki/Component-snippets#mixed-indent
---Describe the buffer's indentation, e.g. "spaces:2" or "tabs:8".
---Falls back to `tabstop` when `shiftwidth` is 0, since Neovim then uses `tabstop` for indents.
---@return string
local function indent_info()
  local sw = vim.bo.shiftwidth
  if sw == 0 then
    sw = vim.bo.tabstop
  end
  local et = vim.bo.expandtab
  local type = et and "spaces" or "tabs"
  return string.format("%s:%d", type, sw)
end

---Build the lualine colors for one mode in the Merino Dark palette.
---Only the section "a" (mode pill) background varies per mode; sections "b" and "c" are shared.
---@param a string Hex background color of the mode pill
---@return table
local function mode_theme(a)
  return {
    a = { fg = "#0d1117", bg = a, gui = "bold" },
    b = { fg = "#e6edf3", bg = "#2e3135" },
    c = { fg = "#b1bac4" },
  }
end

local merino = {
  normal = mode_theme("#58a6ff"),
  insert = mode_theme("#3fb950"),
  visual = mode_theme("#bc8cff"),
  replace = mode_theme("#ff7b72"),
  command = mode_theme("#d29922"),
  inactive = { a = { fg = "#6e7681" }, b = { fg = "#6e7681" }, c = { fg = "#6e7681" } },
}

require("lualine").setup({
  options = {
    icons_enabled = true,
    theme = merino,
    section_separators = { left = "", right = "" },
    component_separators = { left = "", right = "" },
    always_divide_middle = true,
    globalstatus = false,
    refresh = {
      statusline = 1000,
    },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_c = { "filename" },
    lualine_x = {
      {
        -- Shows "PASTE MODE" only while 'paste' is set, otherwise renders nothing
        function()
          return vim.opt.paste:get() and "PASTE MODE" or ""
        end,
        color = { fg = "white", gui = "bold" },
      },
      {
        require("noice").api.status.mode.get,
        cond = require("noice").api.status.mode.has,
        color = { fg = "red", gui = "bold" },
      },
      "filetype",
    },
    lualine_y = { indent_info },
    lualine_z = { "location" },
  },
})
