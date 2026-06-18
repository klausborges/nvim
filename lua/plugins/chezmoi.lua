return {
  {
    "xvzc/chezmoi.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "ibhagwan/fzf-lua",
    },
    cmd = { "ChezmoiEdit", "ChezmoiList" },
    keys = {
      {
        "<leader>fz",
        function()
          require("chezmoi.pick").fzf()
        end,
        desc = "Chezmoi files",
      },
      {
        "<leader>fc",
        function()
          ---@diagnostic disable-next-line: undefined-global
          require("chezmoi.pick").fzf(vim.fn.stdpath("config"), {
            "--path-style",
            "absolute",
            "--include",
            "files,symlinks",
            "--exclude",
            "externals",
          })
        end,
        desc = "Chezmoi config files",
      },
    },
    opts = {},
  },
}
