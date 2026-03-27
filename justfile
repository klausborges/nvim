# List available recipes
default:
    @just --list

# Format all Lua and Markdown files
fmt:
    stylua lua/ lsp/ init.lua
    oxfmt --write '*.md' 'docs/*.md' 'lsp/*.md'

# Lint all Lua files (selene + lua_ls type check)
lint:
    selene .
    VIMRUNTIME="$(nvim --headless --cmd 'echo $VIMRUNTIME' +q 2>&1)" lua-language-server --check=. --checklevel=Warning --check_format=pretty
