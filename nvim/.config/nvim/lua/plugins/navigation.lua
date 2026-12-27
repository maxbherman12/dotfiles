-- Center the screen after treesitter jumps (]f [f ]F [F ]c [c ]a [a ...).
-- LazyVim's keymaps call require("nvim-treesitter-textobjects.move")[method]
-- at press time, so wrapping those functions covers every move key.
-- Centering only happens in normal/visual mode, so `d]f` etc. stay untouched.
local function center_after_moves()
  local move = require("nvim-treesitter-textobjects.move")
  if move._centered then
    return
  end
  move._centered = true
  for _, name in ipairs({
    "goto_next_start",
    "goto_next_end",
    "goto_previous_start",
    "goto_previous_end",
    "goto_next",
    "goto_previous",
  }) do
    local orig = move[name]
    move[name] = function(...)
      orig(...)
      local mode = vim.api.nvim_get_mode().mode
      if not mode:find("o") then
        vim.cmd("normal! zz")
      end
    end
  end
end

return {
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    init = function()
      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyLoad",
        callback = function(ev)
          if ev.data == "nvim-treesitter-textobjects" then
            center_after_moves()
            return true -- remove autocmd
          end
        end,
      })
    end,
  },
}
