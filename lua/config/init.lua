require("config.options")

if vim.g.vscode then
  require("config.vscode")
else
  require("config.lsp")
end
