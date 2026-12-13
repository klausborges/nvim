return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    version = false,
    build = ":TSUpdate",
    lazy = false,
    opts = {
      ensure_installed = {
        "bash",
        "clojure",
        "css",
        "gleam",
        "graphql",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "regex",
        "roc",
        "rust",
        "starlark",
        "svelte",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
        "astro",
      },
      highlight = { enable = true },
      indent = { enable = true, disable = { "markdown" } },
    },
    config = function(_, opts)
      local ts = require("nvim-treesitter")
      ts.setup(opts)

      local installed = {}
      for _, lang in ipairs(ts.get_installed("parsers")) do
        installed[lang] = true
      end

      local missing = vim.tbl_filter(function(lang)
        return not installed[lang]
      end, opts.ensure_installed or {})
      if #missing > 0 then
        ts.install(missing, { summary = true })
      end

      local group = vim.api.nvim_create_augroup("nvim-treesitter-features", { clear = true })

      local function has_parser(lang)
        return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) > 0
      end

      local function has_query(lang, query)
        return vim.treesitter.query.get(lang, query) ~= nil
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        callback = function(event)
          local ft = vim.bo[event.buf].filetype
          local lang = vim.treesitter.language.get_lang(ft) or ft

          if lang == nil or not has_parser(lang) then
            return
          end

          if opts.highlight.enable and has_query(lang, "highlights") then
            pcall(vim.treesitter.start, event.buf)
          end

          if
            opts.indent.enable
            and not vim.list_contains(opts.indent.disable or {}, lang)
            and has_query(lang, "indents")
          then
            vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
