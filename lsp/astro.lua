local lsp_utils = require("config.lsp_utils")

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = lsp_utils.resolve_bin(config.root_dir, "astro-ls")
    return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers)
  end,
  filetypes = { "astro" },
  root_markers = { "astro.config.mjs", "astro.config.ts", "astro.config.js", "package.json" },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, { "astro.config.mjs", "astro.config.ts", "astro.config.js", "package.json" })
    if root and lsp_utils.resolve_bin(root, "astro-ls") and lsp_utils.find_typescript_sdk(root) then
      on_dir(root)
    end
  end,
  init_options = {
    typescript = {},
  },
  before_init = function(_, config)
    config.init_options = config.init_options or {}
    config.init_options.typescript = config.init_options.typescript or {}
    config.init_options.typescript.tsdk = config.init_options.typescript.tsdk
      or lsp_utils.find_typescript_sdk(config.root_dir)
  end,
}
