--
-- Plugin loader
--
-- Loads every Lua file in ./lua/plugins/ (e.g. ./lua/plugins/fzf-lua.lua).
-- Files are loaded in alphabetical order and an error in one file is reported
-- but does not prevent the others from loading.
--

local function load_all()
  local dir = vim.fs.joinpath(vim.fn.stdpath("config"), "lua", "plugins")

  local names = {}
  for name, type in vim.fs.dir(dir) do
    if (type == "file" or type == "link") and name:match("%.lua$") then
      table.insert(names, name:sub(1, -5))
    end
  end
  table.sort(names)

  for _, name in ipairs(names) do
    local module = "plugins." .. name
    local ok, err = pcall(require, module)
    if not ok then
      vim.notify("Failed to load plugin config '" .. module .. "':\n" .. err,
        vim.log.levels.ERROR)
    end
  end
end

load_all()
