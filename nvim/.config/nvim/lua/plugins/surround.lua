-- Classic vim-surround keys: ys{motion}{char}, yss, ds{char}, cs{old}{new}, visual S
return {
  {
    "kylechui/nvim-surround",
    version = "*",
    event = "VeryLazy",
    opts = {},
  },
  -- Give visual-mode S to surround; flash treesitter keeps S in normal/op-pending
  {
    "folke/flash.nvim",
    keys = {
      { "S", mode = "x", false },
    },
  },
}
