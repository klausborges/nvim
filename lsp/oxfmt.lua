local lsp_utils = require("config.lsp_utils")

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = lsp_utils.resolve_bin(config.root_dir, "oxfmt")
    return vim.lsp.rpc.start({ cmd, "--lsp" }, dispatchers)
  end,
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "json",
    "jsonc",
    "yaml",
    "html",
    "css",
    "scss",
    "less",
    "markdown",
    "graphql",
    "toml",
    "vue",
    "handlebars",
  },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { ".oxfmtrc.json", "package.json" })
    if root and not lsp_utils.has_biome_config(root) and lsp_utils.resolve_bin(root, "oxfmt") then
      on_dir(root)
    end
  end,
}
