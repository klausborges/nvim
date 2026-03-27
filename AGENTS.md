# Neovim config (`nvim`)

This directory is a **minimal, modular Neovim configuration** driven by **[lazy.nvim](https://github.com/folke/lazy.nvim)** — the **plugin manager only**, not [LazyVim](https://github.com/LazyVim/LazyVim) (the opinionated distribution).

## Main Directives

- Plugins are usually documented in their own repositories, and installed by repository (usually Github)
  - ALWAYS check the plugin repository for up-to-date information.
- lazy.nvim writes `lazy-lock.json` at config root when plugins are synced.
  - NEVER edit `lazy-lock.json`, it SHOULD always be managed by the user manually.

## How to run this config

- **Dedicated app name (recommended):** `NVIM_APPNAME=<app-name> nvim`
  - Use `NVIM_APPNAME` to target this configuration specifically, as the user may have other configs or a different env set in their session. In practice, this usually matches the config directory name under `~/.config`.

## Layout

| Path                     | Role                                                                                |
| ------------------------ | ----------------------------------------------------------------------------------- |
| `init.lua`               | Sets leaders, loads `lua/config`, bootstraps lazy.nvim, loads `lua/config/lazy.lua` |
| `lua/config/`            | Editor options and lazy.nvim **manager** setup (not individual plugins)             |
| `lua/plugins/init.lua`   | Aggregates plugin **modules** via `import`                                          |
| `lua/plugins/<name>.lua` | One spec module per plugin or feature group                                         |
| `lsp/`                   | Native LSP server configs (`vim.lsp.enable`, Neovim 0.11+)                          |

Plugin specs use lazy.nvim’s `{ import = "plugins.<module>" }` pattern so each file stays small and mergeable.

## Lazy loading

- **Default:** `defaults.lazy = true` in `lua/config/lazy.lua` — new plugins load on demand unless you override.
- **Exceptions:** Some plugins must load at startup (`lazy = false`, high `priority`), e.g. **Tokyo Night** (colorscheme) and **snacks.nvim** (upstream recommends early `setup`; see [snacks.nvim README](https://github.com/folke/snacks.nvim/blob/main/README.md)).

When adding plugins, prefer `event`, `ft`, `keys`, or `cmd` so startup stays fast.

## Adding a plugin

1. Create `lua/plugins/<topic>.lua` returning a **list** of lazy.nvim plugin specs, e.g. `{ { "user/repo", opts = {} } }`.
2. Register it in `lua/plugins/init.lua` with `{ import = "plugins.<topic>" }`.
3. Run `:Lazy` to install/sync; use `:checkhealth` where the plugin documents it (e.g. `:checkhealth snacks`).

Do **not** pull in LazyVim as a dependency unless the user explicitly asks for that distribution.

## References

- [lazy.nvim](https://github.com/folke/lazy.nvim)
  - docs: [lazy.folke.io](https://lazy.folke.io/)
- [folke/snacks.nvim](https://github.com/folke/snacks.nvim)
  - enable sub-features with `opts.<snack> = { enabled = true }`
- [github.com/folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim)
  - call `setup` before `colorscheme` (handled here via lazy.nvim `opts` + `config`)
