# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

A modular Neovim configuration using the native `vim.pack` plugin manager (not lazy.nvim). Targets Neovim 0.13+ (uses `vim.pack.add`, `vim.lsp.config`, `vim.lsp.enable`, and built-in completion via `vim.lsp.completion.enable`).

## Key Design Decisions

- **Plugin management**: Uses `vim.pack.add()` (native Neovim 0.12 pack API), not lazy.nvim. All plugin specs are collected into one `vim.pack.add(all)` call. After first install of telescope-fzf-native, run `make` in its pack directory.
- **Package loader**: `lua/packages/init.lua` scans the directory at runtime. Adding a new plugin group = drop a new `packages/foo.lua` file returning `{ plugins = {...}, setup = fn }`. Use `priority` (integer, higher = earlier) to control setup order; `colorscheme` is `100`, `deps` is `90`, everything else defaults to `0`.
- **LSP**: All LSP server configs live in the `servers` table in `lua/packages/lsp.lua`. Servers are registered via `vim.lsp.config[name]` and lazily enabled by `FileType` autocmds. Mason handles installation. Built-in `vim.lsp.completion.enable()` instead of nvim-cmp.
- **Formatting**: Conform.nvim with format-on-save (`lua/packages/formatting.lua`). Lua uses stylua (2-space indent). JS/TS uses prettierd/prettier.
- **Colorscheme**: Follows `~/.local/state/theme/nvim` (written by the `theme` command) live, with transparent background; Catppuccin Mocha by default; solarized.nvim on native Windows (`lua/packages/colorscheme.lua`).
- **Statusline**: Heavily customized lualine with colors taken from the active colorscheme's `g:terminal_color_*` (rebuilt on `ColorScheme`) and transparent background (`lua/packages/ui.lua`).
- **Python**: Uses pyenv virtualenv named `neovim` for `python3_host_prog` (set in `lua/core/options.lua`).
- **Custom filetypes**: Helm and docker-compose detection in `lua/core/filetypes.lua`.
- **TypeScript/JavaScript**: Uses vtsls LSP server (in `servers` table in `lsp.lua`).
