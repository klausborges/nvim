-- Enable all configured servers (lsp/*.lua).
-- Missing binaries are skipped on attach -- no errors.
vim.lsp.enable({
  "rust_analyzer",
  "tsgo",
  "gleam",
  "roc",
  "clojure_lsp",
  "lua_ls",
  "astro",
  "biome",
  "oxlint",
  "oxfmt",
  "svelte",
})

-- Shared LspAttach keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client then
      vim.notify(
        ("LSP [%s] attached to %s"):format(client.name, vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ":t")),
        vim.log.levels.INFO
      )
    end

    local map = function(keys, func, desc, mode)
      mode = mode or "n"
      vim.keymap.set(mode, keys, func, { buffer = args.buf, desc = "LSP: " .. desc })
    end

    map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "v" })
    map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
  end,
})
