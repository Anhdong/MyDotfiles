return {
  "nvimdev/dashboard-nvim",
  event = "VimEnter",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- one menu entry: icon, label, shortcut key, command
    local function item(icon, desc, key, action)
      return {
        icon = icon .. "  ",
        desc = desc .. string.rep(" ", 20 - #desc),
        key = key,
        key_format = " [%s]",
        action = action,
      }
    end

    require("dashboard").setup({
      theme = "doom",
      config = {
        header = { "", "", "", "Welcome back", os.date("%A, %d %B"), "", "" },
        center = {
          item("\u{f15b}", "New file", "n", "enew"),
          item("\u{f002}", "Find file", "f", "Telescope find_files"),
          item("\u{f0ce}", "Search text", "g", "Telescope live_grep"),
          item("\u{f1da}", "Recent files", "r", "Telescope oldfiles"),
          item("\u{f013}", "Config", "c", "lua require('telescope.builtin').find_files({ cwd = vim.fn.stdpath('config'), follow = true })"),
          item("󰒲", "Plugins", "l", "Lazy"),
          item("\u{f0ad}", "Tools", "m", "Mason"),
          item("\u{f011}", "Quit", "q", "qa"),
        },
        footer = function()
          local stats = require("lazy").stats()
          return { "", stats.count .. " plugins installed" }
        end,
      },
    })
  end,
}
