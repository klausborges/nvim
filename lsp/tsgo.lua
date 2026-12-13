local lsp_utils = require("config.lsp_utils")

---@param root_dir string?
---@return string[]?
local function resolve_cmd(root_dir)
  local effect_tsgo = lsp_utils.resolve_bin(root_dir, "effect-tsgo")
  if effect_tsgo then
    local tsrs = lsp_utils.resolve_bin(root_dir, "tsrs")
    local tool = tsrs and "tsrs" or "tsc"
    return { effect_tsgo, tool, "--lsp", "--stdio" }
  end

  local tsrs = lsp_utils.resolve_bin(root_dir, "tsrs")
  if tsrs then
    return { tsrs, "--lsp", "--stdio" }
  end

  local tsgo = lsp_utils.resolve_bin(root_dir, "tsgo")
  if tsgo then
    return { tsgo, "--lsp", "--stdio" }
  end

  return nil
end

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = resolve_cmd(config.root_dir)
    if not cmd then
      error("tsgo: no TypeScript language server executable found for " .. tostring(config.root_dir))
    end
    return vim.lsp.rpc.start(cmd, dispatchers, { cwd = config.root_dir })
  end,
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { "tsconfig.json", "jsconfig.json", "package.json" },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { "tsconfig.json", "jsconfig.json", "package.json" })
    if root and resolve_cmd(root) then
      on_dir(root)
    end
  end,
}
