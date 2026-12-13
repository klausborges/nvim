# LSP Server Configuration

Each `lsp/*.lua` file is auto-discovered by Neovim 0.11+ via `vim.lsp.enable()`.
Servers are enabled in `lua/config/lsp.lua`. Missing binaries are skipped.

## Server inventory

| Server          | Binary                          | Source           | Filetypes                                                                     |
| --------------- | ------------------------------- | ---------------- | ----------------------------------------------------------------------------- |
| `rust_analyzer` | `rust-analyzer`                 | rustup           | Rust                                                                          |
| `tsgo`          | `effect-tsgo` / `tsrs` / `tsgo` | project / system | JS/TS                                                                         |
| `gleam`         | `gleam lsp`                     | mise / brew      | Gleam                                                                         |
| `roc`           | `roc experimental-lsp`          | mise / release   | Roc                                                                           |
| `clojure_lsp`   | `clojure-lsp`                   | mise / native    | Clojure, EDN                                                                  |
| `lua_ls`        | `lua-language-server`           | brew / system    | Lua                                                                           |
| `astro`         | `astro-ls`                      | project / system | Astro                                                                         |
| `svelte`        | `svelteserver`                  | project / system | Svelte                                                                        |
| `biome`         | `biome`                         | project / system | JS/TS/JSON/JSONC/CSS/GraphQL/Svelte/Astro/Vue                                 |
| `oxlint`        | `oxlint`                        | project / system | JS/TS/Svelte/Astro                                                            |
| `oxfmt`         | `oxfmt`                         | project / system | JS/TS/JSON/JSONC/YAML/HTML/CSS/SCSS/LESS/Markdown/GraphQL/TOML/Vue/Handlebars |

## Tool installation

This config does not install LSP servers. Install them with the system or
project package manager and keep project-local binaries in `node_modules/.bin`
when possible.

| Removed Mason package    | Binary                | Preferred install                                               |
| ------------------------ | --------------------- | --------------------------------------------------------------- |
| `lua-language-server`    | `lua-language-server` | Homebrew formula `lua-language-server`                          |
| `astro-language-server`  | `astro-ls`            | Project devDependency or mise `npm:@astrojs/language-server`    |
| `typescript`             | TypeScript SDK        | Project devDependency or mise `npm:typescript`; needed by Astro |
| `svelte-language-server` | `svelteserver`        | Project devDependency or mise `npm:svelte-language-server`      |

## Priority logic

oxlint/oxfmt are the default. Biome takes over when a Biome config is present.
All JS/TS tool binaries resolve `node_modules/.bin` first, then fall back to
the system `PATH`. Biome and Oxc never run together on the same project.

```mermaid
flowchart TD
    A[Open file] --> B{biome.json / biome.jsonc /\n.biome.json / .biome.jsonc\nin project?}

    B -->|Yes| C{Filetype?}
    C -->|JS/TS/JSON/CSS/GraphQL| D[biome LSP\nformat + lint]
    C -->|Svelte/Astro| E[biome LSP lint\nprettierd format]

    B -->|No| F["oxfmt + oxlint start\n(project bin first, then system)"]
    F --> G{Filetype?}
    G -->|JS/TS| H[oxfmt LSP format\noxlint LSP lint]
    G -->|Svelte/Astro| I[prettierd format\noxlint LSP lint]
    G -->|JSON/JSONC/HTML/CSS/SCSS/LESS\nYAML/Markdown/GraphQL/TOML/Vue/Handlebars| J[oxfmt LSP format]

    A --> K["tsgo always starts for JS/TS\nastro LS always starts for .astro\n(types + completions, not formatting)"]

    style D fill:#4a9,stroke:#333
    style E fill:#4a9,stroke:#333
    style H fill:#49a,stroke:#333
    style I fill:#a94,stroke:#333
    style J fill:#49a,stroke:#333
    style K fill:#666,stroke:#333,color:#fff
```

### conform.nvim decision (JS/TS files only)

```mermaid
flowchart LR
    A[Format on save\nJS/TS file] --> B{oxfmt or biome\nLSP attached?}
    B -->|Yes| C["return {} → lsp_format fallback\nLSP handles formatting"]
    B -->|No| D["return prettierd"]

    style C fill:#49a,stroke:#333
    style D fill:#a94,stroke:#333
```

## How it works

1. **oxlint/oxfmt** use `root_dir` functions that check for `biome.json`,
   `biome.jsonc`, `.biome.json`, and `.biome.jsonc`. If a Biome config is
   found, they don't start (return nil from `root_dir`).

2. **biome** resolves the same config files and only starts when one exists.

3. **conform.nvim** handles the prettierd fallback for JS/TS files when no
   LSP formatter is attached, and always uses prettierd for Svelte/Astro
   (oxfmt doesn't support those yet).

4. For all other filetypes (HTML, CSS, YAML, Markdown, JSON, etc.),
   `lsp_format = "fallback"` delegates to whichever LSP is running (oxfmt or biome).
