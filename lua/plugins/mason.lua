local interactive = #vim.api.nvim_list_uis() > 0

return {
  {
    "mason-org/mason.nvim",
    lazy = false,
    opts = {},
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        -- LSP servers (Mason package names)
        "lua-language-server",
        "astro-language-server",
        "svelte-language-server",
      },
      run_on_start = interactive,
    },
  },
}
