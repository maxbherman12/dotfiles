-- LSP display: inline diagnostics and code actions
-- Switches: lua/config/toggles.lua
local on = require("config.toggles")

local specs = {
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    cond = on.tiny_inline_diagnostic,
    event = "VeryLazy",
    priority = 1000,
    opts = { options = { multilines = { enabled = true } } },
    config = function(_, opts)
      local tiny = require("tiny-inline-diagnostic")
      tiny.setup(opts)
      local shown = true
      Snacks.toggle({
        name = "Wrapped Inline Diagnostics",
        get = function() return shown end,
        set = function(state)
          shown = state
          if state then tiny.enable() else tiny.disable() end
          -- fall back to LazyVim's normal inline text while this is off
          vim.diagnostic.config({
            virtual_text = not state and { spacing = 4, source = "if_many", prefix = "●" } or false,
          })
        end,
      }):map("<leader>uv")
    end,
  },

  {
    "rachartier/tiny-code-action.nvim",
    cond = on.tiny_code_action,
    event = "LspAttach",
    opts = { picker = "snacks" },
  },
}

if on.tiny_inline_diagnostic then
  specs[#specs + 1] = { "neovim/nvim-lspconfig", opts = { diagnostics = { virtual_text = false } } }
end

if on.tiny_code_action then
  specs[#specs + 1] = {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ["*"] = {
          keys = {
            {
              "<leader>ca",
              function() require("tiny-code-action").code_action() end,
              desc = "Code Action (preview)",
              mode = { "n", "x" },
              has = "codeAction",
            },
          },
        },
      },
    },
  }
end

return specs
