-- Search list for :GoDoc: every package, plus every standard library symbol
-- (sync.RWMutex, sync.RWMutex.Lock, net/http.Get, ...).
-- Symbols come from the api/*.txt files that ship with Go, so there is nothing extra to install.
local M = {}

local cache ---@type string[]?

local function std_symbols()
  if cache then
    return cache
  end
  local items, seen = {}, {}
  local function add(name)
    if not seen[name] then
      seen[name] = true
      items[#items + 1] = name
    end
  end
  local goroot = vim.trim(vim.fn.system({ "go", "env", "GOROOT" }))
  for _, file in ipairs(vim.fn.glob(goroot .. "/api/go1*.txt", true, true)) do
    for line in io.lines(file) do
      -- "pkg sync, type RWMutex struct"; per-platform lines ("pkg os (linux-arm), ...") don't match
      local pkg, kind, rest = line:match("^pkg ([^%s,]+), (%a+) (.+)$")
      if pkg and kind == "method" then
        local type_name, method = rest:match("^%(%*?([%w_]+).-%) ([%w_]+)")
        if type_name then
          add(pkg .. "." .. type_name .. "." .. method)
        end
      elseif pkg then
        local name = rest:match("^[%w_]+")
        if name then
          add(pkg .. "." .. name)
        end
      end
    end
  end
  cache = items
  return items
end

function M.get_items()
  local items, seen = {}, {}
  local packages = require("godoc.adapters.go").setup().get_items()
  for _, list in ipairs({ packages, std_symbols() }) do
    for _, item in ipairs(list) do
      if not seen[item] then
        seen[item] = true
        items[#items + 1] = item
      end
    end
  end
  return items
end

-- godoc.nvim can only jump to pkg.Symbol, so for pkg.Type.Method go to the type.
function M.goto_definition(item, picker_gotodef)
  local owner = item:match("^(.*%.[%w_]+)%.[%w_]+$")
  local is_method = owner and vim.tbl_contains(std_symbols(), item)
  require("godoc.adapters.go").setup().goto_definition(is_method and owner or item, picker_gotodef)
end

return M
