-- Markdown tweaks on top of LazyVim's `lang.markdown` extra.
local mdl_config = vim.fn.expand("~/.markdownlint-cli2.yaml")

return {
  -- Linting: use the global markdownlint config (~/.markdownlint-cli2.yaml)
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          args = { "--config", mdl_config, "-" },
        },
      },
    },
  },

  -- Format-on-save `--fix` pass uses the same config
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ["markdownlint-cli2"] = {
          prepend_args = { "--config", mdl_config },
        },
      },
    },
  },

  -- In-buffer rendering (already installed by the extra; toggle with <leader>um)
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      render_modes = { "n", "c", "t" }, -- show raw markdown while in insert mode
      anti_conceal = { enabled = true }, -- raw text on the cursor line
      heading = {
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        width = "block",
        left_pad = 1,
        right_pad = 2,
      },
      checkbox = { enabled = true },
      pipe_table = { preset = "round" },
      code = { language_name = true, border = "thin" },
    },
  },
}
