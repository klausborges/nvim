require("config.options")

if not vim.g.vscode then
  require("config.lsp")
end
