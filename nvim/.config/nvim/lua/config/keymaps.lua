-- Keymaps are automatically loaded on the VeryLazy event
-- LazyVim defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

-- jj to leave insert mode
map("i", "jj", "<Esc>", { desc = "Exit insert mode" })

-- Keep cursor centered when jumping / searching
-- map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
-- map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
map("n", "n", "nzzzv", { desc = "Next match (centered)" })
map("n", "N", "Nzzzv", { desc = "Prev match (centered)" })

-- Paste over a selection without clobbering the register
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

-- Dotfiles repo from any project (opens files in place; cwd unchanged)
local dotfiles = vim.fn.expand("~/dotfiles")
map("n", "<leader>fd", function()
  Snacks.picker.files({ cwd = dotfiles, hidden = true })
end, { desc = "Find dotfiles file" })
map("n", "<leader>fD", function()
  Snacks.picker.grep({ cwd = dotfiles, hidden = true })
end, { desc = "Grep dotfiles" })

-- Switches for optional plugins
map("n", "<leader>uP", function()
  vim.cmd.edit(vim.fn.stdpath("config") .. "/lua/config/toggles.lua")
end, { desc = "Plugin Toggles (edit file)" })
