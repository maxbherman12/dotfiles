-- Git: diff viewer and status signs in oil
-- Switches: lua/config/toggles.lua
local on = require("config.toggles")

local specs = {
  {
    "martindur/zdiff.nvim",
    cond = on.zdiff,
    cmd = "Zdiff",
    keys = {
      { "<leader>gz", "<cmd>Zdiff<cr>", desc = "Zdiff (uncommitted)" },
      { "<leader>gZ", "<cmd>Zdiff main<cr>", desc = "Zdiff (vs main)" },
    },
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("zdiff_keys", { clear = true }),
        pattern = "zdiff",
        callback = function(ev)
          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
          end
          map("<CR>", "<cmd>ZdiffOpen<cr>", "Open source line")
          map("<Tab>", "<cmd>ZdiffToggle<cr>", "Expand/collapse file")
          map("R", "<cmd>ZdiffRefresh<cr>", "Refresh")
          map("q", "<cmd>bdelete<cr>", "Close")
        end,
      })
    end,
  },

  {
    "refractalize/oil-git-status.nvim",
    cond = on.oil_git_status,
    lazy = false, -- must be ready before `nvim <dir>` opens oil
    dependencies = { "stevearc/oil.nvim" },
    opts = {},
  },
}

if on.oil_git_status then
  specs[#specs + 1] = { "stevearc/oil.nvim", opts = { win_options = { signcolumn = "yes:2" } } }
end

return specs
