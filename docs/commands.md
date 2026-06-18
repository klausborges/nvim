# Useful Commands

## Plugin management (lazy.nvim)

| Command        | What it does                    |
| -------------- | ------------------------------- |
| `:Lazy`        | Open lazy.nvim dashboard        |
| `:Lazy sync`   | Install, update & clean plugins |
| `:Lazy update` | Update all plugins              |
| `:Lazy health` | Run lazy.nvim health check      |
| `:checkhealth` | Run all health checks           |

## fzf-lua

| Command                   | What it does            |
| ------------------------- | ----------------------- |
| `:FzfLua`                 | Pick any fzf-lua picker |
| `:FzfLua files`           | Find files              |
| `:FzfLua live_grep`       | Live grep               |
| `:FzfLua buffers`         | Switch buffer           |
| `:FzfLua helptags`        | Search help tags        |
| `:FzfLua keymaps`         | Search all keymaps      |
| `:FzfLua git_status`      | Git status              |
| `:FzfLua git_commits`     | Git commits             |
| `:FzfLua lsp_references`  | LSP references          |
| `:FzfLua lsp_definitions` | LSP definitions         |
| `:FzfLua resume`          | Reopen last picker      |

### Inside an fzf-lua picker

| Key      | Action                        |
| -------- | ----------------------------- |
| `ctrl-q` | Select all + send to quickfix |
| `ctrl-u` | Half-page up                  |
| `ctrl-d` | Half-page down                |
| `ctrl-f` | Preview page down             |
| `ctrl-b` | Preview page up               |

## chezmoi.nvim

| Command                         | What it does                            |
| ------------------------------- | --------------------------------------- |
| `:ChezmoiList`                  | List chezmoi-managed files              |
| `:ChezmoiList --include=files`  | List managed files with custom args     |
| `:ChezmoiEdit ~/.zshrc`         | Open the chezmoi source for a target    |
| `:ChezmoiEdit ~/.zshrc --watch` | Open a target and apply changes on save |

> `chezmoi.nvim` is also wired into `fzf-lua`: use `<leader>fz` for all
> managed files and `<leader>fc` for files under this Neovim config path.

## oil.nvim

| Command        | What it does                         |
| -------------- | ------------------------------------ |
| `:Oil`         | Open parent directory in current buf |
| `:Oil --float` | Open parent directory in float       |
| `:Oil <path>`  | Open specific directory              |

> File ops: just edit the buffer -- rename by changing text, delete by
> removing lines, create by typing new names. Save with `:w` to apply.

## LSP

| Command                                           | What it does                     |
| ------------------------------------------------- | -------------------------------- |
| `:checkhealth vim.lsp`                            | Show LSP health / active clients |
| `:lua vim.lsp.stop_client(vim.lsp.get_clients())` | Stop all LSP clients             |

> Configured servers: `rust_analyzer`, `tsgo`, `lua_ls`, `astro`, `svelte`, `biome`, `oxlint`, `oxfmt`.
> Missing binaries silently fail -- no errors.
> `lua_ls`, `astro`, and `svelte` are auto-installed via Mason. `biome`, `oxlint`, `oxfmt`, and `tsgo` resolve `node_modules/.bin` first and fall back to the system `PATH`; `rust_analyzer` comes from the system or rustup.

## Formatting / Linting

| Command        | What it does                              |
| -------------- | ----------------------------------------- |
| `:ConformInfo` | Show active formatters for current buffer |

> Format on save is enabled. Falls back to LSP if no formatter configured.
> Add formatters in `lua/plugins/conform.lua` (`formatters_by_ft`).
> Add linters in `lua/plugins/lint.lua` (`linters_by_ft`).

## Mason (tool installer)

| Command                 | What it does                                  |
| ----------------------- | --------------------------------------------- |
| `:Mason`                | Open Mason UI                                 |
| `:MasonInstall <pkg>`   | Install a package                             |
| `:MasonUninstall <pkg>` | Uninstall a package                           |
| `:MasonUpdate`          | Update Mason registry                         |
| `:MasonToolsInstall`    | Install missing tools from `ensure_installed` |
| `:MasonToolsUpdate`     | Install missing tools and update listed tools |

> mason-tool-installer auto-installs packages in `ensure_installed` on startup.
> Add tools using **Mason package names** (e.g. `lua-language-server`, not `lua_ls`).

## which-key

| Command              | What it does             |
| -------------------- | ------------------------ |
| `:WhichKey`          | Show all mappings        |
| `:WhichKey <leader>` | Show all leader mappings |

## Trouble

| Command                | What it does             |
| ---------------------- | ------------------------ |
| `:Trouble diagnostics` | Open diagnostics list    |
| `:Trouble symbols`     | Open symbols list        |
| `:Trouble lsp`         | Open LSP references/defs |
| `:Trouble qflist`      | Open quickfix in Trouble |

## Noice

| Command          | What it does              |
| ---------------- | ------------------------- |
| `:Noice`         | Show message history      |
| `:Noice last`    | Show last message         |
| `:Noice errors`  | Show errors               |
| `:Noice dismiss` | Dismiss all notifications |

## Built-in Neovim

| Command              | What it does                     |
| -------------------- | -------------------------------- |
| `:set spell`         | Toggle spell checking            |
| `:noh`               | Clear search highlight           |
| `:messages`          | Show message history             |
| `:registers`         | Show register contents           |
| `:marks`             | Show all marks                   |
| `:jumps`             | Show jump list                   |
| `:changes`           | Show change list                 |
| `:verbose map <key>` | Show where a mapping was defined |
