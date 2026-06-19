# nvim

personal neovim configuration built with [lazy.nvim](https://github.com/folke/lazy.nvim).

## requirements

- neovim 0.11+
- git
- `fzf` for `fzf-lua`
- `rg` recommended for grep pickers
- `fd` recommended for faster file pickers
- `chezmoi` for `chezmoi.nvim` commands and pickers
- `lazygit` for `<leader>gl`
- `stylua` and `oxfmt` for `just fmt`
- `prettierd` for JS/TS fallback formatting and Svelte/Astro formatting
- `lua-language-server` for Lua LSP
- optional: `@astrojs/language-server` plus `typescript` for Astro LSP
- optional: `svelte-language-server` for Svelte LSP
- optional: `ImageMagick` plus a compatible terminal (`kitty`, `ghostty`, `wezterm`, or tmux passthrough) for `snacks.image`

## layout

| path           | role                                              |
| -------------- | ------------------------------------------------- |
| `init.lua`     | entry point -- sets leaders, bootstraps lazy.nvim |
| `lua/config/`  | editor options, LSP setup                         |
| `lua/plugins/` | one spec file per plugin or feature group         |
| `lsp/`         | native LSP server configs (neovim 0.11+)          |

## first run

1. start Neovim with `NVIM_APPNAME=<app-name> nvim`
2. let lazy.nvim install plugins
3. run `:checkhealth`
4. run `:checkhealth snacks` if you want explorer/image/dashboard features verified

## docs

- [key mappings](docs/mappings.md)
- [useful commands](docs/commands.md)
- [LSP server setup](lsp/README.md)

## license

[MIT](LICENSE)
