-- Markdown tweaks on top of LazyVim's `lang.markdown` extra, styled like glow's tokyo-night theme.
-- <leader>cg swaps to glow's real output and back, <leader>um toggles rendering.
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

  -- In-buffer rendering
  {
    "MeanderingProgrammer/render-markdown.nvim",
    keys = {
      {
        "<leader>cg",
        function() require("util.glow").toggle() end,
        ft = "markdown",
        desc = "Glow view",
      },
    },
    opts = {
      render_modes = { "n", "c", "t" }, -- show raw markdown while in insert mode
      anti_conceal = { enabled = true }, -- raw text on the cursor line
      heading = { icons = {}, backgrounds = {} }, -- keep the #, no colored bars
      bullet = { icons = { "•" } },
      checkbox = {
        enabled = true,
        unchecked = { icon = "[ ]" },
        checked = { icon = "[✓]" },
      },
      code = {
        style = "normal", -- no language label
        left_pad = 2,
        disable_background = true,
      },
      quote = { icon = "│" },
      dash = { icon = "-", width = 8 },
      pipe_table = { border_enabled = false },
      win_options = {
        colorcolumn = { default = vim.o.colorcolumn, rendered = "" },
        -- two-column left margin after the line numbers
        statuscolumn = {
          default = vim.o.statuscolumn,
          rendered = "%!v:lua.LazyVim.statuscolumn() .. '  '",
        },
      },
    },
  },
  {
    "folke/tokyonight.nvim",
    opts = {
      on_highlights = function(hl, c)
        for i = 1, 6 do
          hl["@markup.heading." .. i .. ".markdown"] = { fg = c.magenta, bold = true }
          hl["RenderMarkdownH" .. i .. "Fg"] = { fg = c.magenta, bold = true }
          hl["RenderMarkdownH" .. i] = { fg = c.magenta, bold = true }
          hl["RenderMarkdownQuote" .. i] = { fg = c.fg_dark }
        end
        hl["@markup.raw.markdown_inline"] = { fg = c.green }
        hl.RenderMarkdownCodeInline = { fg = c.green }
        hl.RenderMarkdownBullet = { fg = c.fg_dark }
        hl.RenderMarkdownUnchecked = { fg = c.fg_dark }
        hl.RenderMarkdownChecked = { fg = c.fg_dark }
        hl.RenderMarkdownDash = { fg = c.comment }
        hl.RenderMarkdownTableHead = { fg = c.fg_dark }
        hl.RenderMarkdownTableRow = { fg = c.fg_dark }
      end,
    },
  },
}
