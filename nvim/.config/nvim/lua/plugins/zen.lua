-- Zen mode via snacks.nvim (already bundled with LazyVim).
--   <leader>z   zen: centered window, backdrop, dim out-of-scope code, hide noise
--   <leader>uz  same (LazyVim default)
--   <leader>uZ  zoom: maximise window, keep UI
--   <leader>uD  dim only (twilight-style scope dimming)
return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>z", function() Snacks.zen() end, desc = "Zen mode" },
    },
    opts = {
      zen = {
        -- Snacks.toggle ids; previous state is restored when zen closes
        toggles = {
          dim = true,
          git_signs = false,
          mini_diff_signs = false,
          diagnostics = false,
          inlay_hints = false,
        },
        show = { statusline = false, tabline = false },
        win = {
          width = 120,
          -- Opaque backdrop: hides everything outside the zen window.
          -- `blend` = % of the editor bg mixed into `bg`
          -- (0 = exactly `bg`, 100 = no backdrop at all).
          backdrop = { transparent = false, blend = 0, bg = "#1e2530" }, -- dark slate
        },
        -- Soft-wrap prose in the zen window (window-local, gone when it closes)
        on_open = function(win)
          if vim.bo[win.buf].filetype == "markdown" then
            vim.wo[win.win].wrap = true
            vim.wo[win.win].linebreak = true
          end
        end,
      },
    },
  },
}
