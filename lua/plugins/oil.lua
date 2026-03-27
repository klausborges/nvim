return {
  {
    "stevearc/oil.nvim",
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      default_file_explorer = true,
      skip_confirm_for_simple_edits = true,
      watch_for_changes = true,
    },
    -- Must load at startup to hijack directory buffers (replaces netrw)
    lazy = false,
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    keys = {
      { "-", "<CMD>Oil<CR>", desc = "Open parent directory (Oil)" },
    },
  },
}
