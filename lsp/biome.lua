local lsp_utils = require("config.lsp_utils")

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = lsp_utils.resolve_bin(config.root_dir, "biome")
    return vim.lsp.rpc.start({ cmd, "lsp-proxy" }, dispatchers)
  end,
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "json",
    "jsonc",
    "css",
    "graphql",
    "svelte",
    "astro",
    "vue",
  },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, lsp_utils.biome_markers)
    if root and lsp_utils.resolve_bin(root, "biome") then
      on_dir(root)
    end
  end,
}
