return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>cf",
        function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        desc = "Format buffer",
      },
    },
    opts = function()
      -- For JS/TS: prefer LSP formatters (oxfmt/biome), fall back to prettierd
      local function js_formatters(bufnr)
        local clients = vim.lsp.get_clients({ bufnr = bufnr })
        for _, client in ipairs(clients) do
          if client.name == "oxfmt" or client.name == "biome" then
            vim.notify(("Format: using LSP [%s]"):format(client.name), vim.log.levels.DEBUG)
            return {}
          end
        end
        vim.notify("Format: using prettierd (no LSP formatter)", vim.log.levels.DEBUG)
        return { "prettierd" }
      end

      return {
        formatters_by_ft = {
          lua = { "stylua" },
          javascript = js_formatters,
          javascriptreact = js_formatters,
          typescript = js_formatters,
          typescriptreact = js_formatters,
          -- oxfmt doesn't support svelte/astro yet
          svelte = function()
            vim.notify("Format: using prettierd (svelte)", vim.log.levels.DEBUG)
            return { "prettierd" }
          end,
          astro = function()
            vim.notify("Format: using prettierd (astro)", vim.log.levels.DEBUG)
            return { "prettierd" }
          end,
          -- all other filetypes: lsp_format = "fallback" handles it
          -- (oxfmt LSP covers html, css, yaml, markdown, json, graphql, etc.)
        },
        format_on_save = {
          timeout_ms = 500,
          lsp_format = "fallback",
        },
      }
    end,
  },
}
