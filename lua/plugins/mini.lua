return {
  { "echasnovski/mini.surround", event = "VeryLazy", opts = {} },
  { "echasnovski/mini.ai", event = "VeryLazy", opts = {} },
  {
    "echasnovski/mini.pairs",
    cond = not vim.g.vscode,
    event = "InsertEnter",
    opts = {},
  },
  { "echasnovski/mini.move", event = "VeryLazy", opts = {} },
  {
    "echasnovski/mini.operators",
    event = "VeryLazy",
    opts = {
      replace = { prefix = "gr" },
    },
  },
  { "echasnovski/mini.align", event = "VeryLazy", opts = {} },
}
