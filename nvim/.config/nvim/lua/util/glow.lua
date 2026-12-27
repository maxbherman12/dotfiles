-- Swap a markdown window between the editable buffer and glow's real output.
-- Uses the current buffer text, so unsaved changes show up too.
local M = {}

local MAX_WIDTH = 120
local STYLE = "tokyo-night" -- glow ignores the style in glow.yml when piped

local function show(buf, win)
  vim.api.nvim_win_set_buf(win, buf)
end

function M.toggle()
  local win = vim.api.nvim_get_current_win()
  local src = vim.b.glow_source
  if src then
    if vim.api.nvim_buf_is_valid(src) then
      show(src, win)
    end
    return
  end

  if vim.fn.executable("glow") == 0 then
    vim.notify("glow is not installed (brew install glow)", vim.log.levels.WARN)
    return
  end

  src = vim.api.nvim_get_current_buf()
  local width = math.min(vim.api.nvim_win_get_width(win), MAX_WIDTH)
  local res = vim
    .system({ "glow", "--pager=false", "--images=false", "-s", STYLE, "-w", tostring(width), "-" }, {
      stdin = vim.api.nvim_buf_get_lines(src, 0, -1, false),
      env = { CLICOLOR_FORCE = "1", COLORTERM = "truecolor" },
      timeout = 5000,
    })
    :wait()
  if res.code ~= 0 then
    vim.notify("glow failed: " .. (res.stderr or ""), vim.log.levels.ERROR)
    return
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = "wipe"
  vim.b[buf].glow_source = src
  show(buf, win)

  -- Local to this buffer in this window, so the source keeps its own settings
  local wo = vim.wo[win][0]
  wo.number = false
  wo.relativenumber = false
  wo.statuscolumn = ""
  wo.signcolumn = "no"
  wo.colorcolumn = ""
  wo.list = false
  wo.spell = false

  local out = res.stdout:gsub("^\n+", ""):gsub("%s+$", ""):gsub("\n", "\r\n")
  local chan = vim.api.nvim_open_term(buf, {})
  vim.bo[buf].scrollback = 100000
  -- \27[?25l hides the terminal's own cursor
  vim.api.nvim_chan_send(chan, "\27[?25l" .. out)
  vim.schedule(function()
    if vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) == buf then
      vim.api.nvim_win_set_cursor(win, { 1, 0 })
    end
  end)

  for _, lhs in ipairs({ "q", "<leader>cg" }) do
    vim.keymap.set("n", lhs, M.toggle, { buffer = buf, desc = "Back to markdown" })
  end
end

return M
