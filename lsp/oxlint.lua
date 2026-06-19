local lsp_utils = require("config.lsp_utils")

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = lsp_utils.resolve_bin(config.root_dir, "oxlint")
    return vim.lsp.rpc.start({ cmd, "--lsp" }, dispatchers)
  end,
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "svelte", "astro" },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { ".oxlintrc.json", "oxlint.config.ts", "package.json" })
    if root and not lsp_utils.has_biome_config(root) and lsp_utils.resolve_bin(root, "oxlint") then
      on_dir(root)
    end
  end,
}
