-- Editor UI: column guide and quickfix window
-- Switches: lua/config/toggles.lua
local on = require("config.toggles")

return {
  {
    "m4xshen/smartcolumn.nvim",
    cond = on.smartcolumn,
    event = "VeryLazy",
    opts = {
      colorcolumn = "100", -- same as config/options.lua
      disabled_filetypes = {
        "help", "text", "markdown", "oil", "lazy", "mason", "checkhealth", "noice", "trouble", "snacks_dashboard",
      },
    },
  },

  {
    "stevearc/quicker.nvim",
    cond = on.quicker,
    ft = "qf",
    opts = {
      keys = {
        {
          ">",
          function() require("quicker").expand({ before = 2, after = 2, add_to_existing = true }) end,
          desc = "Expand quickfix context",
        },
        { "<", function() require("quicker").collapse() end, desc = "Collapse quickfix context" },
      },
    },
  },
}
