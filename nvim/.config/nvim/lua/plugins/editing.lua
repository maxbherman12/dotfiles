-- Code editing helpers: split/join blocks
-- Switches: lua/config/toggles.lua
local on = require("config.toggles")

return {
  {
    "Wansmer/treesj",
    cond = on.treesj,
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    keys = { { "<leader>m", function() require("treesj").toggle() end, desc = "Split/Join Block" } },
    opts = { use_default_keymaps = false },
  },
}
