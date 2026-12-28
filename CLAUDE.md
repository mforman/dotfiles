# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/). Targets macOS primarily, with partial Linux/WSL support and a smaller native Windows setup (PowerShell 7, winget).

## Repository Architecture

### Templating
`.chezmoi.toml.tmpl` defines data variables available in all `.tmpl` files:

**Prompted** (stored in `~/.config/chezmoi/chezmoi.toml` after `chezmoi init`): `name`, `email`, `isPersonal`, `workEmail`, `workDir`, `adminEmail`, `sshSignKey`.

**Computed** (derived from machine state, not prompted):
- `isWSL` — `true` when running under WSL (Linux kernel with "microsoft" in osrelease). Use `{{ if .isWSL }}` in templates; do **not** re-derive inline with the `and`/`contains`/`lower` expression — that pattern is what `isWSL` replaces. Note: Go templates do not short-circuit `and`, so `.chezmoi.kernel.osrelease` must only be accessed inside a `{{ if eq .chezmoi.os "linux" }}` guard (which is how `isWSL` is computed in `.chezmoi.toml.tmpl`).

Shared templates live in `.chezmoitemplates/`.

### XDG Base Directory
All configs follow the XDG Base Directory spec. `~/.zshenv` sets the XDG vars (`XDG_CONFIG_HOME`, `XDG_DATA_HOME`, `XDG_STATE_HOME`, `XDG_CACHE_HOME`) and `ZDOTDIR` for every zsh invocation, then sources `~/.shellenv` for everything else (PATH + XDG redirects like `AZURE_CONFIG_DIR`, `DOCKER_CONFIG`, `CARGO_HOME`, etc.). `~/.shellenv` is exports-only and safe in non-interactive contexts; bash on Linux sources it from `~/.bashrc` and `~/.bash_profile`. Use bare `$XDG_CONFIG_HOME` etc. — never the `${XDG_CONFIG_HOME:-$HOME/.config}` fallback pattern inline.

### Package Managers: mise vs brew
- **mise** (`private_dot_config/mise/config.toml.tmpl`): language runtimes and their package managers (node, python, pnpm), plus CLIs that are missing or lag in brew/apt (herdr, worktrunk). mise itself comes from the official installer, never brew.
- **brew** (`Brewfile.tmpl`): everything else on macOS — casks, fonts, and system/C-library tools. Avoid formulae that pull in brew's node/python; install npm/pip CLIs via mise (`npm:<pkg>`, `pipx:<pkg>`) instead.
- **winget** (`winget.json`): everything on Windows except runtimes; the install script loops over its package IDs. herdr and worktrunk are left out of mise on Windows.
- **Mason** (nvim): LSPs and formatters used only by nvim (e.g. stylua, prettierd) — don't duplicate them in the Brewfile.

### Windows
- chezmoi can't run bash there: `run_*.sh.tmpl` scripts must render empty on Windows, and bash `modify_` targets must be listed in the Windows block of `.chezmoiignore`. Windows scripts are `*.ps1.tmpl`.
- `run_onchange_after_setup-powershell.ps1.tmpl` sets `XDG_CONFIG_HOME` as a user variable so nvim reads `~/.config/nvim`.
- Windows Terminal's `settings.json` (under `AppData/`) is a `chezmoi:modify-template`, which runs without bash. It merges font, colors and default profile into whatever Terminal wrote.

### Key Managed Configurations

| Source path | Destination | Notes |
|---|---|---|
| `dot_shellenv.tmpl` | `~/.shellenv` | Exports-only env file (PATH + XDG redirects: `AZURE_CONFIG_DIR`, `DOCKER_CONFIG`, `CARGO_HOME`, `NPM_CONFIG_CACHE`, etc.). Safe in non-interactive shells. Sourced by `~/.zshenv` (zsh) and `~/.bashrc`/`~/.bash_profile` (bash on Linux). **No `tput`, subshells, or anything requiring a TTY** — those belong in `.zshrc`. |
| `private_dot_config/zsh/dot_zshrc.tmpl` | `~/.config/zsh/.zshrc` | Fallback shell; vi-mode, fzf, zoxide, mise activation; inline functions (`dotcheck`, `az-adm`) |
| `private_dot_config/zsh/dot_zsh_aliases` | `~/.config/zsh/.zsh_aliases` | Global aliases (`alias -g`) — intentional; keeps history portable |
| `private_dot_config/private_fish/config.fish.tmpl` | `~/.config/fish/config.fish` | Login shell, set by `run_onchange_after_set-login-shell.sh.tmpl`; imports `~/.shellenv` through bash. Intel Macs get the binary from `.chezmoiexternal.toml.tmpl`, since Homebrew has no Intel bottle |
| `private_dot_config/powershell/profile.ps1` | `~/.config/powershell/profile.ps1` | PowerShell 7 profile; native path on macOS/Linux, loaded from `$PROFILE` on Windows (Documents may be in OneDrive) |
| `private_dot_config/git/config.tmpl` | `~/.config/git/config` | SSH signing, conditional include for work dir, difftastic difftool |
| `private_dot_config/nvim/` | `~/.config/nvim/` | Modular `init.lua` → `lua/core/` (options, keymaps, autocmds) + `lua/packages/` (one file per feature), native `vim.pack` (Neovim 0.13+), built-in LSP/completion. Has its own `CLAUDE.md`. |
| `private_dot_config/herdr/config.toml.tmpl` | `~/.config/herdr/config.toml` | herdr multiplexer (installed via mise); theme name comes from `theme`'s state; rest of `~/.config/herdr/` is ignored |
| `dot_local/bin/executable_theme` | `~/.local/bin/theme` | Theme switcher for Ghostty, herdr, nvim, fish and k9s; holds the theme table and writes the choice to `~/.local/state/theme/`, which is not managed by chezmoi. k9s reads `skins/current.yaml`, which chezmoi only creates (Mocha) and `theme` overwrites |
| `private_dot_config/zsh/encrypted_executable_expana-db.sh.age` | `~/.config/zsh/expana-db.sh` | Work-only Azure Postgres helper (source to define `expana-db`); age-encrypted, key in 1Password (`op://Expana/chezmoi-age`) |
| `run_once_before_decrypt-age-key.sh.tmpl` | _(script)_ | Fetches age key from 1Password on first apply; work machines only |

### Git Config Conditionals (`private_dot_config/git/config.tmpl`)
- `includeIf "gitdir:~/<workDir>/"` pulls in `~/<workDir>/.gitconfig` for work repos, overriding `user.email` with `workEmail`.
- Personal machines skip the work gitconfig entirely.
