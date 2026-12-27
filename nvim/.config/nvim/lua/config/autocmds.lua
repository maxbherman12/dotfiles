-- Autocmds are automatically loaded on the VeryLazy event
-- LazyVim defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

-- Go: <leader>rr saves and runs the current file in a terminal split
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("go_run", { clear = true }),
  pattern = "go",
  callback = function(ev)
    vim.keymap.set("n", "<leader>rr", function()
      vim.cmd.write()
      local file = vim.api.nvim_buf_get_name(ev.buf)
      Snacks.terminal({ "go", "run", file }, {
        cwd = vim.fs.dirname(file),
        interactive = false,
        auto_close = false,
      })
    end, { buffer = ev.buf, desc = "Go run file" })
  end,
})
