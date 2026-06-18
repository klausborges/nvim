if vim.g.vscode_clipboard then
  vim.g.clipboard = vim.g.vscode_clipboard
end

-- vscode-neovim still uses cmdheight/message volume in its output reveal logic.
-- Keep VS Code-specific message noise low without affecting standalone Neovim.
vim.opt.cmdheight = 2
vim.opt.report = 99999
vim.opt.shortmess:append({ s = true, S = true, W = true })

vim.keymap.set({ "n", "x", "o" }, "gc", "<Plug>VSCodeCommentary", {
  remap = true,
  silent = true,
  desc = "Comment via VS Code",
})

vim.keymap.set("n", "gcc", "<Plug>VSCodeCommentaryLine", {
  remap = true,
  silent = true,
  desc = "Comment line via VS Code",
})
