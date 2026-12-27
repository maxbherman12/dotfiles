-- One switch per optional plugin. Set a line to false, then :restart.
-- Open this file with <leader>uP. Plugins that are off stay installed.
return {
  -- plugins/lsp.lua
  tiny_inline_diagnostic = true, -- wrapped inline errors; instant toggle: <leader>uv
  tiny_code_action = true, -- <leader>ca with a diff preview

  -- plugins/editing.lua
  treesj = true, -- <leader>m split/join blocks

  -- plugins/git.lua
  zdiff = true, -- <leader>gz / <leader>gZ all changes in one buffer
  oil_git_status = true, -- git status signs in oil

  -- plugins/ui.lua
  smartcolumn = true, -- column guide only when a line is too long
  quicker = true, -- editable quickfix, > and < for context

  -- plugins/go.lua
  godoc = true, -- \d in Go files, :GoDoc
  gopher = true, -- Go files: \t tags, \e if-err, \i implement, \g test
}
