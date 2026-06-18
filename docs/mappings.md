# Key Mappings

Leader: `<Space>`

> Tip: press `<leader>?` to show buffer-local keymaps via which-key.

## Find (`<leader>f`)

| Key               | Action               |
| ----------------- | -------------------- |
| `<leader><space>` | Find files           |
| `<leader>ff`      | Find files           |
| `<leader>fr`      | Recent files         |
| `<leader>fb`      | Buffers              |
| `<leader>fz`      | Chezmoi files        |
| `<leader>fc`      | Chezmoi config files |

## Search (`<leader>s`)

| Key          | Action                          |
| ------------ | ------------------------------- |
| `<leader>sg` | Live grep                       |
| `<leader>sw` | Grep word under cursor (normal) |
| `<leader>sw` | Grep selection (visual)         |
| `<leader>sh` | Help tags                       |
| `<leader>sk` | Keymaps                         |
| `<leader>sd` | Document diagnostics            |
| `<leader>sD` | Workspace diagnostics           |
| `<leader>sr` | Resume last picker              |
| `<leader>s:` | Command history                 |
| `<leader>ss` | Document symbols                |
| `<leader>sS` | Workspace symbols               |

## Git (`<leader>g`)

| Key          | Action                       |
| ------------ | ---------------------------- |
| `<leader>gf` | Git files                    |
| `<leader>gc` | Git commits                  |
| `<leader>gs` | Git status                   |
| `<leader>gB` | Git browse (open in browser) |
| `<leader>gl` | LazyGit                      |

## LSP (go-to, via fzf-lua)

| Key  | Action                |
| ---- | --------------------- |
| `gd` | Go to definition      |
| `gR` | References            |
| `gI` | Go to implementation  |
| `gy` | Go to type definition |

## LSP (built-in Neovim)

| Key  | Action           |
| ---- | ---------------- |
| `K`  | Hover            |
| `gO` | Document symbols |

> `mini.operators` uses the `gr` prefix, so the default Neovim `gr*` LSP
> mappings are not available here. Use `<leader>ca`, `<leader>cr`, `gR`,
> `gI`, and `gy` instead.

## Code (`<leader>c`)

| Key          | Action                   |
| ------------ | ------------------------ |
| `<leader>ca` | Code action (n/v)        |
| `<leader>cf` | Format buffer            |
| `<leader>cr` | Rename symbol            |
| `<leader>cR` | Rename file (LSP-aware)  |
| `<leader>cs` | Symbols (Trouble)        |
| `<leader>cl` | LSP references (Trouble) |

## Explorer (`<leader>e`)

| Key         | Action               |
| ----------- | -------------------- |
| `<leader>e` | Toggle file explorer |

### Inside the explorer sidebar

| Key         | Action                        |
| ----------- | ----------------------------- |
| `a`         | Add file (trailing `/` = dir) |
| `d`         | Delete                        |
| `r`         | Rename (LSP-aware)            |
| `c` / `m`   | Copy / Move                   |
| `h` / `l`   | Collapse / Expand directory   |
| `H`         | Toggle hidden files           |
| `I`         | Toggle git-ignored files      |
| `.`         | cd into directory             |
| `<BS>`      | Go up one directory           |
| `]g` / `[g` | Next / prev git change        |
| `]e` / `[e` | Next / prev error             |
| `]d` / `[d` | Next / prev diagnostic        |
| `P`         | Toggle preview                |
| `<leader>/` | Grep in current directory     |
| `Z`         | Close all directories         |

## Oil (file explorer)

| Key     | Context    | Action                       |
| ------- | ---------- | ---------------------------- |
| `-`     | any buffer | Open parent directory        |
| `<CR>`  | oil buffer | Select (open file/enter dir) |
| `-`     | oil buffer | Go to parent directory       |
| `<C-s>` | oil buffer | Open in vertical split       |
| `<C-h>` | oil buffer | Open in horizontal split     |
| `<C-t>` | oil buffer | Open in new tab              |
| `<C-p>` | oil buffer | Preview                      |
| `<C-c>` | oil buffer | Close oil                    |
| `<C-l>` | oil buffer | Refresh                      |
| `g.`    | oil buffer | Toggle hidden files          |
| `g?`    | oil buffer | Show help                    |

## Buffers (`<leader>b`)

| Key          | Action                 |
| ------------ | ---------------------- |
| `<S-h>`      | Previous buffer        |
| `<S-l>`      | Next buffer            |
| `<leader>bd` | Delete buffer          |
| `<leader>bp` | Pin buffer             |
| `<leader>bP` | Close unpinned buffers |
| `<leader>bo` | Close other buffers    |

## Words (LSP references)

| Key  | Action             |
| ---- | ------------------ |
| `]]` | Next LSP reference |
| `[[` | Prev LSP reference |

## Diagnostics (`<leader>x`)

| Key          | Action                            |
| ------------ | --------------------------------- |
| `<leader>xx` | Diagnostics (Trouble)             |
| `<leader>xX` | Buffer diagnostics (Trouble)      |
| `<leader>xL` | Location list (Trouble)           |
| `<leader>xQ` | Quickfix list (Trouble)           |
| `<leader>xv` | Toggle virtual text (end-of-line) |
| `<leader>xl` | Toggle virtual lines (below)      |

## Flash (motion)

| Key     | Mode  | Action              |
| ------- | ----- | ------------------- |
| `s`     | n/x/o | Flash jump          |
| `S`     | n/x/o | Flash Treesitter    |
| `r`     | o     | Remote Flash        |
| `R`     | o/x   | Treesitter Search   |
| `<C-s>` | c     | Toggle Flash Search |

## Scratch / Dim / Debug

| Key          | Action                |
| ------------ | --------------------- |
| `<leader>S`  | Open scratch buffer   |
| `<leader>sB` | Select scratch buffer |
| `<leader>D`  | Toggle dim mode       |
| `<leader>dp` | Debug inspect         |

## Terminal / Zen

| Key         | Action          |
| ----------- | --------------- |
| `<C-/>`     | Toggle terminal |
| `<leader>z` | Zen mode        |

## Completion (blink.cmp)

| Key         | Mode | Action                |
| ----------- | ---- | --------------------- |
| `<C-space>` | i    | Show / toggle docs    |
| `<C-y>`     | i    | Accept completion     |
| `<C-e>`     | i    | Dismiss               |
| `<C-n>`     | i    | Next item             |
| `<C-p>`     | i    | Previous item         |
| `<C-b>`     | i    | Scroll docs up        |
| `<C-f>`     | i    | Scroll docs down      |
| `<C-k>`     | i    | Toggle signature help |
| `<Tab>`     | i    | Snippet jump forward  |
| `<S-Tab>`   | i    | Snippet jump backward |

## Align (mini.align)

| Key  | Mode | Action              |
| ---- | ---- | ------------------- |
| `ga` | n/v  | Align (interactive) |
| `gA` | n/v  | Align with preview  |

> Select lines visually, press `ga`, type split character (e.g. `=`).

## Session (`<leader>q`)

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>qs` | Restore session (cwd)  |
| `<leader>qS` | Select session         |
| `<leader>ql` | Restore last session   |
| `<leader>qd` | Stop session recording |

## TODO comments

| Key          | Action           |
| ------------ | ---------------- |
| `]t`         | Next TODO        |
| `[t`         | Prev TODO        |
| `<leader>st` | Search TODOs     |
| `<leader>xt` | TODOs in Trouble |

## Surround (mini.surround)

| Key                | Action                      |
| ------------------ | --------------------------- |
| `sa{motion}{char}` | Add surrounding             |
| `sd{char}`         | Delete surrounding          |
| `sr{old}{new}`     | Replace surrounding         |
| `sf{char}`         | Find surrounding (forward)  |
| `sF{char}`         | Find surrounding (backward) |
| `sh{char}`         | Highlight surrounding       |

> Examples: `saiw"` wraps word in quotes, `sd"` deletes quotes, `sr"'` changes `"` to `'`

## Incremental Selection (treesitter)

| Key         | Mode | Action                  |
| ----------- | ---- | ----------------------- |
| `<C-space>` | n    | Init / expand selection |
| `<BS>`      | x    | Shrink selection        |

## Textobjects (mini.ai)

| Key  | Action               |
| ---- | -------------------- |
| `a)` | Around parentheses   |
| `i)` | Inside parentheses   |
| `af` | Around function call |
| `if` | Inside function call |
| `aa` | Around argument      |
| `ia` | Inside argument      |
| `at` | Around tag           |
| `it` | Inside tag           |

> Works with all operators: `d`, `c`, `y`, `v`, etc.

## Move (mini.move)

| Key     | Mode | Action     |
| ------- | ---- | ---------- |
| `Alt-h` | n/v  | Move left  |
| `Alt-j` | n/v  | Move down  |
| `Alt-k` | n/v  | Move up    |
| `Alt-l` | n/v  | Move right |

## Operators (mini.operators)

| Key  | Action                     |
| ---- | -------------------------- |
| `g=` | Evaluate text              |
| `gr` | Replace text with register |
| `gx` | Exchange text regions      |
| `gm` | Multiply (duplicate) text  |
| `gs` | Sort text                  |

> All are operators: combine with motions, e.g. `griw` replaces word with register, `gsiB` sorts lines inside braces.
> `mini.operators` uses `gx` for exchange and remaps the built-in `gx` URL opener to `gX` if `gX` is still free.

## Misc

| Key         | Action                           |
| ----------- | -------------------------------- |
| `<leader>?` | Buffer-local keymaps (which-key) |
