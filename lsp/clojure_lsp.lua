--- @type vim.lsp.Config
return {
  cmd = { "clojure-lsp" },
  filetypes = { "clojure", "edn" },
  root_markers = { "bb.edn", "deps.edn", "project.clj", "shadow-cljs.edn", ".git" },
}
