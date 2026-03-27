local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.mouse = "a"
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.splitbelow = true
opt.splitright = true
opt.undofile = true
opt.clipboard = "unnamedplus"
opt.updatetime = 250
opt.timeoutlen = 200
opt.cmdheight = 0

local virtual_text_config = {
  -- filter by severity
  -- severity = { min = vim.diagnostic.severity.WARN },
  -- show source name (e.g. "oxlint", "biome")
  source = true,
  -- icon before message (default "■")
  prefix = "●",
  -- spaces between code and message
  spacing = 4,
}

vim.diagnostic.config({
  virtual_text = virtual_text_config,
  -- full diagnostic below line (off by default, toggle with <leader>xl)
  -- when enabled: { current_line = true } = only current line, true = all lines
  virtual_lines = false,
  -- show signs in the sign column
  signs = true,
  -- underline diagnostics
  underline = true,
  -- don't update diagnostics while typing
  update_in_insert = false,
})

-- Toggle short diagnostic message at end of line
vim.keymap.set("n", "<leader>xv", function()
  local current = vim.diagnostic.config() or {}
  local enabled = current.virtual_text and true or false
  vim.diagnostic.config({ virtual_text = not enabled and virtual_text_config or false })
  vim.notify("Diagnostics: virtual text " .. (not enabled and "on" or "off"), vim.log.levels.INFO)
end, { desc = "Toggle virtual text" })

-- Toggle full diagnostic message below current line
vim.keymap.set("n", "<leader>xl", function()
  local current = vim.diagnostic.config() or {}
  local enabled = current.virtual_lines and true or false
  vim.diagnostic.config({ virtual_lines = not enabled and { current_line = true } or false })
  vim.notify("Diagnostics: virtual lines " .. (not enabled and "on" or "off"), vim.log.levels.INFO)
end, { desc = "Toggle virtual lines" })
