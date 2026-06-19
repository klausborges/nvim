local lsp_utils = require("config.lsp_utils")

--- @type vim.lsp.Config
return {
  cmd = function(dispatchers, config)
    local cmd = lsp_utils.resolve_bin(config.root_dir, "svelteserver")
    return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers)
  end,
  filetypes = { "svelte" },
  root_markers = { "svelte.config.js", "svelte.config.ts", "svelte.config.cjs", "svelte.config.mjs" },
  root_dir = function(bufnr, on_dir)
    local root = vim.fs.root(bufnr, {
      "svelte.config.js",
      "svelte.config.ts",
      "svelte.config.cjs",
      "svelte.config.mjs",
      "package.json",
      ".git",
    })
    if root and lsp_utils.resolve_bin(root, "svelteserver") then
      on_dir(root)
    end
  end,
}
