-- Go: docs, struct tags, if-err, interface stubs, test generation
-- Switches: lua/config/toggles.lua
local on = require("config.toggles")

local specs = {
  {
    "fredrikaverpil/godoc.nvim",
    cond = on.godoc,
    version = "*",
    cmd = "GoDoc",
    keys = { { "<localleader>d", "<cmd>GoDoc<cr>", desc = "Go Docs", ft = "go" } },
    opts = {
      picker = { type = "snacks" },
      adapters = {
        {
          name = "go",
          opts = {
            command = "GoDoc",
            -- search symbols such as sync.RWMutex, not just package names
            get_items = function() return require("util.go_symbols").get_items() end,
            goto_definition = function(...) return require("util.go_symbols").goto_definition(...) end,
          },
        },
      },
    },
  },

  {
    "olexsmir/gopher.nvim",
    cond = on.gopher,
    ft = "go",
    opts = {},
    keys = {
      { "<localleader>t", "<cmd>GoTagAdd json<cr>", desc = "Add JSON Tags", ft = "go" },
      { "<localleader>e", "<cmd>GoIfErr<cr>", desc = "Insert if err != nil", ft = "go" },
      { "<localleader>i", ":GoImpl ", desc = "Implement Interface", ft = "go" },
      { "<localleader>g", "<cmd>GoTestAdd<cr>", desc = "Generate Test", ft = "go" },
    },
  },
}

if on.gopher then
  specs[#specs + 1] = {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "gomodifytags", "impl", "gotests", "iferr" } },
  }
end

return specs
