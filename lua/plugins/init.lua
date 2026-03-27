if vim.g.vscode then
  -- vscode-neovim works best with a minimal plugin set:
  -- keep normal-mode editing/textobject plugins, disable completion, LSP,
  -- UI overlays, explorers, fuzzy finders, and statusline/bufferline plugins.
  return {
    { import = "plugins.mini" },
    { import = "plugins.flash" },
  }
end

return {
  { import = "plugins.colorscheme" },
  { import = "plugins.snacks" },
  { import = "plugins.fzf" },
  { import = "plugins.which-key" },
  { import = "plugins.oil" },
  { import = "plugins.mason" },
  { import = "plugins.conform" },
  { import = "plugins.lint" },
  { import = "plugins.lazydev" },
  { import = "plugins.trouble" },
  { import = "plugins.ts-comments" },
  { import = "plugins.flash" },
  { import = "plugins.noice" },
  { import = "plugins.mini" },
  { import = "plugins.persistence" },
  { import = "plugins.todo-comments" },
  { import = "plugins.blink" },
  { import = "plugins.lualine" },
  { import = "plugins.bufferline" },
  { import = "plugins.treesitter" },
}
