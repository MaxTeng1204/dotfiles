local M = {}

local function path()
  return vim.fn.stdpath('config') .. '/.theme'
end

function M.save(name)
  name = (name and name ~= '') and name or vim.g.colors_name
  if name == nil or name == '' then return end
  vim.fn.writefile({ name }, path())
end

function M.apply_saved()
  local name = nil
  local f = io.open(path(), 'r')
  if f then
    name = f:read '*a':gsub('%s+', '')
    f:close()
  end
  if name == '' then name = nil end
  if name == nil then
    name = 'gruvbox' -- default when nothing is stored yet
  end
  local ok, err = pcall(function() vim.cmd.colorscheme(name) end)
  if not ok then
    vim.notify('Stored theme ' .. name .. ' is not available: ' .. tostring(err), vim.log.levels.WARN)
  end
  return ok
end

return M
