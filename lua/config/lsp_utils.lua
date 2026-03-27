local M = {}

M.biome_markers = { "biome.json", "biome.jsonc", ".biome.json", ".biome.jsonc" }

function M.find_local_bin(root_dir, name)
  local dir = root_dir
  while dir and dir ~= "" do
    local local_bin = dir .. "/node_modules/.bin/" .. name
    if vim.fn.executable(local_bin) == 1 then
      return local_bin
    end

    local parent = vim.fn.fnamemodify(dir, ":h")
    if parent == dir then
      break
    end
    dir = parent
  end

  return name
end

function M.has_biome_config(root_dir)
  if not root_dir or root_dir == "" then
    return false
  end

  for _, marker in ipairs(M.biome_markers) do
    if vim.uv.fs_stat(root_dir .. "/" .. marker) then
      return true
    end
  end

  return false
end

return M
