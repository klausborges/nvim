--- snacks.nvim: setup runs early; keep lazy = false (see folke/snacks.nvim README).
return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      -- enabled snacks (require setup)
      bigfile = { enabled = true },
      notifier = { enabled = true },
      quickfile = { enabled = true },
      explorer = { enabled = true },
      dashboard = { enabled = true },
      image = { enabled = true },
      indent = { enabled = true, exclude = { "markdown" } },
      input = { enabled = true },
      scope = { enabled = true },
      statuscolumn = { enabled = true },
      words = { enabled = true },
      -- picker config (explorer uses picker internally)
      picker = {
        sources = {
          explorer = {
            layout = { preset = "right" },
          },
        },
      },
    },
    keys = {
      -- explorer
      {
        "<leader>e",
        function()
          Snacks.explorer()
        end,
        desc = "File explorer",
      },
      -- git
      {
        "<leader>gB",
        function()
          Snacks.gitbrowse()
        end,
        desc = "Git browse",
      },
      {
        "<leader>gl",
        function()
          Snacks.lazygit()
        end,
        desc = "LazyGit",
      },
      -- buffers
      {
        "<leader>bd",
        function()
          Snacks.bufdelete()
        end,
        desc = "Delete buffer",
      },
      -- terminal
      {
        "<C-/>",
        function()
          Snacks.terminal()
        end,
        desc = "Toggle terminal",
      },
      {
        "<C-_>",
        function()
          Snacks.terminal()
        end,
        desc = "Toggle terminal",
      },
      -- zen
      {
        "<leader>z",
        function()
          Snacks.zen()
        end,
        desc = "Zen mode",
      },
      -- words (LSP reference navigation)
      {
        "]]",
        function()
          Snacks.words.jump(1, true)
        end,
        desc = "Next LSP reference",
      },
      {
        "[[",
        function()
          Snacks.words.jump(-1, true)
        end,
        desc = "Prev LSP reference",
      },
      -- scratch
      {
        "<leader>S",
        function()
          Snacks.scratch()
        end,
        desc = "Scratch buffer",
      },
      {
        "<leader>sB",
        function()
          Snacks.scratch.select()
        end,
        desc = "Select scratch buffer",
      },
      -- dim
      {
        "<leader>D",
        function()
          Snacks.dim()
        end,
        desc = "Toggle dim",
      },
      -- debug
      {
        "<leader>dp",
        function()
          Snacks.debug.inspect()
        end,
        desc = "Debug inspect",
      },
      -- rename
      {
        "<leader>cR",
        function()
          Snacks.rename.rename_file()
        end,
        desc = "Rename file (LSP)",
      },
    },
  },
}
