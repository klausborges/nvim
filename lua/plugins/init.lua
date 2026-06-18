local imports = {
  { import = "plugins.shared" },
}

if vim.g.vscode then
  table.insert(imports, { import = "plugins.vscode" })
else
  table.insert(imports, { import = "plugins.standalone" })
end

return imports
