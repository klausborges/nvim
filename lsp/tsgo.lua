local lsp_utils = require("config.lsp_utils")

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = lsp_utils.resolve_bin(config.root_dir, "tsgo")
    return vim.lsp.rpc.start({ cmd, "--lsp", "--stdio" }, dispatchers)
  end,
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { "tsconfig.json", "jsconfig.json", "package.json" },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { "tsconfig.json", "jsconfig.json", "package.json" })
    if root and lsp_utils.resolve_bin(root, "tsgo") then
      on_dir(root)
    end
  end,
}
