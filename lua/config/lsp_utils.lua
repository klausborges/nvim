local M = {}

M.biome_markers = { "biome.json", "biome.jsonc", ".biome.json", ".biome.jsonc" }

local global_typescript_sdk
local global_typescript_checked = false

function M.resolve_bin(root_dir, name)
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

  if vim.fn.executable(name) == 1 then
    return name
  end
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

local function has_typescript_sdk_files(path)
  return vim.uv.fs_stat(path .. "/typescript.js") or vim.uv.fs_stat(path .. "/tsserverlibrary.js")
end

function M.find_typescript_sdk(root_dir)
  local dir = root_dir
  while dir and dir ~= "" do
    local sdk = dir .. "/node_modules/typescript/lib"
    if has_typescript_sdk_files(sdk) then
      return sdk
    end

    local parent = vim.fn.fnamemodify(dir, ":h")
    if parent == dir then
      break
    end
    dir = parent
  end

  if global_typescript_checked then
    return global_typescript_sdk
  end

  global_typescript_checked = true
  if vim.fn.executable("npm") ~= 1 then
    return nil
  end

  local ok, roots = pcall(vim.fn.systemlist, { "npm", "root", "-g" })
  if not ok or vim.v.shell_error ~= 0 or not roots[1] or roots[1] == "" then
    return nil
  end

  local sdk = roots[1] .. "/typescript/lib"
  if has_typescript_sdk_files(sdk) then
    global_typescript_sdk = sdk
  end

  return global_typescript_sdk
end

return M
